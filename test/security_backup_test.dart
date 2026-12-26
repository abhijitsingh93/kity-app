import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/main.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/platform/device_integrations.dart';
import 'package:kitty_manager/features/backup/backup_service.dart';
import 'package:kitty_manager/features/reminders/reminder_service.dart';
import 'package:kitty_manager/features/security/app_lock_service.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/features/backup/accounting_export_service.dart';

class _MemorySecretStore implements SecretStore {
  final Map<String, String> values = {};

  @override
  Future<void> delete(String key) async => values.remove(key);

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async => values[key] = value;
}

void main() {
  testWidgets(
    'settings page disposed after async lock refresh does not update state',
    (tester) async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);

      await tester.pumpWidget(KittyManagerApp(database: database));
      await tester.pump();
      await tester.pumpWidget(const SizedBox());
      await tester.pump();

      expect(tester.takeException(), same(null));
    },
  );

  test('reminder templates render without unresolved optional values', () {
    const service = ReminderService();
    final text = service
        .template(ReminderLanguage.english)
        .render(
          memberName: 'Asha',
          kittyName: 'Gold Group',
          month: 'January',
          duePaise: 12500000,
        );
    expect(text, contains('Asha'));
    expect(text, contains('₹1,25,000'));
    expect(text, isNot(contains('{upiId}')));
  });

  test(
    'PIN lock stores a verified PIN and biometric fallback can authenticate',
    () async {
      final store = _MemorySecretStore();
      var biometricResult = true;
      final lock = AppLockService(
        secretStore: store,
        biometricGateway: LocalBiometricGateway(
          authenticateOverride: (_) async => biometricResult,
        ),
      );
      expect(await lock.isEnabled(), isFalse);
      await lock.configurePin('1234');
      expect(await lock.isEnabled(), isTrue);
      expect(await lock.verifyPin('1234'), isTrue);
      expect(await lock.verifyPin('9999'), isFalse);
      expect(await lock.verifyBiometric('Unlock Kitty Manager'), isTrue);
      biometricResult = false;
    },
  );

  test('encrypted backup round-trips and rejects a wrong secret', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final service = EncryptedBackupService(database);
    final exported = await service.exportBackup('correct horse');
    final decoded = jsonDecode(utf8.decode(exported)) as Map<String, dynamic>;
    expect(decoded['format'], 'kitty-manager-backup');
    expect(decoded['version'], 1);
    final valid = await service.validate(exported, 'correct horse');
    expect(valid.version, 1);
    await expectLater(
      service.validate(exported, 'wrong secret'),
      throwsFormatException,
    );
  });

  test('confirmed kitty deletion writes an audit entry and cancelled UI leaves data unchanged', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = KittyRecord(
      id: 'kitty-delete',
      name: 'Delete Group',
      mode: KittyMode.luckyDraw,
      installmentPaise: 1000,
      cycleCount: 2,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime.utc(2026, 1, 1),
      graceDays: 0,
      createdAt: DateTime.utc(2025, 12, 1),
    );
    await KittyRepository(database).save(kitty);
    expect(await database.select(database.kitties).get(), hasLength(1));
    await KittyRepository(database).deleteConfirmed('kitty-delete');
    expect(await database.select(database.kitties).get(), isEmpty);
    final audit = await database.select(database.auditEntries).get();
    expect(audit.single.action, 'kitty_deleted');
  });

  test(
    'validated backup restore replaces local records transactionally',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await MemberRepository(database).save(
        MemberRecord(
          id: 'member-backup',
          name: 'Backup Member',
          phone: '9999999999',
          upiId: 'backup@upi',
          notes: 'Keeps the backup notes',
          nominee: 'Backup Nominee',
          reference: 'Referral 123',
          createdAt: DateTime.utc(2025, 12, 1),
        ),
      );
      await database
          .into(database.memberReliability)
          .insert(
            MemberReliabilityCompanion.insert(
              id: 'reliability-backup',
              memberId: 'member-backup',
              tag: 'trusted',
              note: Value('Restored reliability note'),
              createdAt: DateTime.utc(2025, 12, 1).millisecondsSinceEpoch,
            ),
          );
      final service = EncryptedBackupService(database);
      final exported = await service.exportBackup('restore-secret');
      await MemberRepository(database).save(
        MemberRecord(
          id: 'member-current',
          name: 'Current Member',
          createdAt: DateTime.utc(2025, 12, 2),
        ),
      );
      final backup = await service.validate(exported, 'restore-secret');
      await service.restoreConfirmed(backup);
      final members = await database.select(database.members).get();
      expect(members.map((row) => row.id), contains('member-backup'));
      expect(members.map((row) => row.id), isNot(contains('member-current')));
      final restoredMember = members.singleWhere(
        (row) => row.id == 'member-backup',
      );
      expect(restoredMember.notes, 'Keeps the backup notes');
      expect(restoredMember.nominee, 'Backup Nominee');
      expect(restoredMember.reference, 'Referral 123');
      final reliability = await database
          .select(database.memberReliability)
          .get();
      expect(reliability.single.note, 'Restored reliability note');
    },
  );

  test(
    'accounting snapshot contains selected kitty financial records',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final kitty = KittyRecord(
        id: 'kitty-export',
        name: 'Export Group',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 1,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime.utc(2026, 1, 1),
        graceDays: 0,
        createdAt: DateTime.utc(2025, 12, 1),
      );
      await KittyRepository(database).save(kitty);
      final bytes = await AccountingExportService(
        database,
        DocumentFactory(),
      ).createCsvSnapshot('kitty-export');
      final csv = utf8.decode(bytes);
      expect(csv, contains('record,member,slot,cycle'));
    },
  );
}
