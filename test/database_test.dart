import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';

import 'dart:io';

import 'package:kitty_manager/core/database/database_backup.dart';

void main() {
  test('creates the schema and enforces foreign keys', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    final foreignKeys = await database
        .customSelect('PRAGMA foreign_keys')
        .getSingle();
    expect(foreignKeys.read<int>('foreign_keys'), 1);

    final tableNames = await database
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
        .map((row) => row.read<String>('name'))
        .get();
    expect(
      tableNames,
      containsAll(['kitties', 'members', 'kitty_cycles', 'payments']),
    );
    expect(database.schemaVersion, 2);

    final indexNames = await database
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'index'")
        .map((row) => row.read<String>('name'))
        .get();
    expect(
      indexNames,
      containsAll([
        'kitties_status_created',
        'members_name',
        'slot_holders_member',
        'payout_allocations_slot_holder',
        'member_reliability_member_time',
      ]),
    );

    await expectLater(
      database
          .into(database.kittySlots)
          .insert(
            KittySlotsCompanion.insert(
              id: 'orphan-slot',
              kittyId: 'missing-kitty',
              slotNumber: 1,
            ),
          ),
      throwsA(isA<Exception>()),
    );
  });

  test(
    'pre-migration backup preserves database bytes and retention limit',
    () async {
      final tempDirectory = await Directory.systemTemp.createTemp(
        'kitty-manager-backup-test',
      );
      addTearDown(() => tempDirectory.delete(recursive: true));
      final databaseFile = File('${tempDirectory.path}/kitty_manager.sqlite');
      await databaseFile.writeAsString('existing database bytes');

      final backup = DatabaseBackupSupport.createPreMigrationBackup(
        databaseFile: databaseFile,
        fromVersion: 1,
        toVersion: 2,
      );

      expect(await backup.readAsString(), 'existing database bytes');
      for (var index = 0; index < 6; index++) {
        DatabaseBackupSupport.createPreMigrationBackup(
          databaseFile: databaseFile,
          fromVersion: 1,
          toVersion: 2,
        );
      }
      final backupDirectory = Directory(
        '${tempDirectory.path}/kitty_manager_backups',
      );
      expect(backupDirectory.listSync().whereType<File>(), hasLength(5));
    },
  );
}
