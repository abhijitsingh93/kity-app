import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/core/platform/device_integrations.dart';
import 'package:kitty_manager/features/backup/profile_export_service.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'member workbooks include stored fields and omit database IDs',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final members = MemberRepository(database);
      await members.save(
        MemberRecord(
          id: 'member-1',
          name: 'Asha सिंह',
          phone: '9876543210',
          upiId: 'asha@upi',
          notes: 'Prefers WhatsApp',
          nominee: 'Ravi Singh',
          reference: 'Ravi',
          createdAt: DateTime(2026, 12, 1),
        ),
      );
      await members.save(
        MemberRecord(
          id: 'member-2',
          name: 'Neha Patel',
          createdAt: DateTime(2026, 12, 2),
        ),
      );
      final service = ProfileExportService(database, DocumentFactory());

      final individual = await service.createMemberWorkbook(
        memberId: 'member-1',
      );
      final individualValues = _sheetValues(individual, 'Member Profiles');
      expect(individualValues, containsAll(['Asha सिंह', '9876543210']));
      expect(individualValues, containsAll(['asha@upi', 'Prefers WhatsApp']));
      expect(individualValues, containsAll(['Ravi Singh', 'Ravi']));
      expect(individualValues, isNot(contains('member-1')));

      final bulk = await service.createMemberWorkbook();
      final bulkValues = _sheetValues(bulk, 'Member Profiles');
      expect(bulkValues, containsAll(['Asha सिंह', 'Neha Patel']));
      expect(bulkValues, contains('Not provided'));
      expect(bulkValues, isNot(contains('member-2')));

      expect(await service.createMemberPdf(memberId: 'member-1'), isNotEmpty);
    },
  );

  test(
    'kitty workbooks include roster and schedule without transactions',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final kitties = KittyRepository(database);
      final populated = KittyRecord(
        id: 'kitty-1',
        name: 'December kitty',
        mode: KittyMode.luckyDraw,
        installmentPaise: 250000,
        cycleCount: 2,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2027, 1, 1),
        graceDays: 3,
        createdAt: DateTime(2026, 12, 1),
        lateFeeKind: 'fixed',
        lateFeePaise: 2500,
      );
      final unassociated = KittyRecord(
        id: 'kitty-2',
        name: 'Empty kitty',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 1,
        frequency: CycleFrequency.weekly,
        firstDueDate: DateTime(2027, 2, 1),
        graceDays: 0,
        createdAt: DateTime(2026, 12, 2),
      );
      await kitties.save(populated);
      await kitties.save(unassociated);
      await MemberRepository(database).save(
        MemberRecord(
          id: 'member-1',
          name: 'Asha Singh',
          createdAt: DateTime(2026, 12, 1),
        ),
      );
      await EnrollmentRepository(database).createSlot(
        kittyId: populated.id,
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-1', shareBasisPoints: 10000),
        ],
      );
      final service = ProfileExportService(database, DocumentFactory());

      final bulk = await service.createKittyWorkbook();
      final values = _sheetValues(bulk, 'Kitty Profiles');
      expect(values, containsAll(['December kitty', 'Empty kitty']));
      expect(values, contains('Slot 1'));
      expect(values, contains('Asha Singh · 100% · Active'));
      expect(values, contains('No members are enrolled in this kitty.'));
      expect(values, contains('Cycle 1'));
      expect(values, isNot(contains('kitty-1')));
      expect(values, isNot(contains('member-1')));
      expect(values, isNot(contains('Dues and payments')));

      expect(await service.createKittyPdf(kittyId: populated.id), isNotEmpty);
    },
  );

  test('empty profile exports report that there is no data', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final service = ProfileExportService(database, DocumentFactory());

    await expectLater(
      service.createMemberWorkbook(),
      throwsA(
        isA<StateError>().having(
          (error) => error.message,
          'message',
          'No members to export.',
        ),
      ),
    );
  });
}

List<String> _sheetValues(Uint8List bytes, String sheetName) {
  final sheet = Excel.decodeBytes(bytes)[sheetName];
  return sheet.rows
      .expand((row) => row)
      .where((cell) => cell?.value is TextCellValue)
      .map((cell) => (cell!.value as TextCellValue).value.text ?? '')
      .toList(growable: false);
}
