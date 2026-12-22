import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';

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
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'index'",
        )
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
}
