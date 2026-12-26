import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'database_backup.dart';

part 'app_database.g.dart';

const int _databaseSchemaVersion = 2;

@TableIndex(name: 'kitties_status_created', columns: {#status, #createdAt})
class Kitties extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get mode => text()();
  IntColumn get installmentPaise => integer()();
  IntColumn get cycleCount => integer()();
  TextColumn get frequency => text()();
  IntColumn get firstDueAt => integer()();
  IntColumn get commissionBasisPoints => integer().nullable()();
  TextColumn get dividendBasis => text().nullable()();
  TextColumn get dividendDisposition => text().nullable()();
  TextColumn get retailBonusKind => text().nullable()();
  IntColumn get retailBonusValue => integer().nullable()();
  TextColumn get redemptionMode => text().nullable()();
  IntColumn get graceDays => integer().withDefault(const Constant(0))();
  TextColumn get lateFeeKind => text().nullable()();
  IntColumn get lateFeePaise => integer().nullable()();
  IntColumn get lateFeeBasisPoints => integer().nullable()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  IntColumn get redeemedAt => integer().nullable()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@TableIndex(name: 'members_name', columns: {#name})
class Members extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get upiId => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get nominee => text().nullable()();
  TextColumn get reference => text().nullable()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@TableIndex(name: 'slots_kitty_active', columns: {#kittyId, #isActive})
class KittySlots extends Table {
  TextColumn get id => text()();
  TextColumn get kittyId =>
      text().references(Kitties, #id, onDelete: KeyAction.cascade)();
  IntColumn get slotNumber => integer()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {kittyId, slotNumber},
  ];
}

@TableIndex(name: 'slot_holders_member', columns: {#memberId, #slotId})
class SlotHolders extends Table {
  TextColumn get id => text()();
  TextColumn get slotId =>
      text().references(KittySlots, #id, onDelete: KeyAction.cascade)();
  TextColumn get memberId =>
      text().references(Members, #id, onDelete: KeyAction.restrict)();
  IntColumn get shareBasisPoints => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {slotId, memberId},
  ];
}

@TableIndex(name: 'cycles_kitty_due', columns: {#kittyId, #dueAt})
class KittyCycles extends Table {
  TextColumn get id => text()();
  TextColumn get kittyId =>
      text().references(Kitties, #id, onDelete: KeyAction.cascade)();
  IntColumn get cycleNumber => integer()();
  IntColumn get dueAt => integer()();
  BoolColumn get isFreeInstallment =>
      boolean().withDefault(const Constant(false))();
  IntColumn get retailBonusPaise => integer().withDefault(const Constant(0))();
  TextColumn get winnerMemberId => text().nullable().references(
    Members,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get winnerSlotId => text().nullable().references(
    KittySlots,
    #id,
    onDelete: KeyAction.restrict,
  )();
  IntColumn get bidDiscountPaise => integer().nullable()();
  IntColumn get commissionPaise => integer().nullable()();
  IntColumn get payoutPaise => integer().nullable()();
  TextColumn get payoutStatus =>
      text().withDefault(const Constant('pending'))();
  IntColumn get payoutAt => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {kittyId, cycleNumber},
  ];
}

@TableIndex(name: 'dues_cycle_holder', columns: {#cycleId, #slotHolderId})
class InstallmentDues extends Table {
  TextColumn get id => text()();
  TextColumn get cycleId =>
      text().references(KittyCycles, #id, onDelete: KeyAction.cascade)();
  TextColumn get slotHolderId =>
      text().references(SlotHolders, #id, onDelete: KeyAction.restrict)();
  IntColumn get amountPaise => integer()();
  IntColumn get penaltyPaise => integer().withDefault(const Constant(0))();
  IntColumn get dividendCreditPaise =>
      integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {cycleId, slotHolderId},
  ];
}

@TableIndex(name: 'payments_due_date', columns: {#dueId, #paidAt})
class Payments extends Table {
  TextColumn get id => text()();
  TextColumn get dueId =>
      text().references(InstallmentDues, #id, onDelete: KeyAction.cascade)();
  IntColumn get amountPaise => integer()();
  IntColumn get paidAt => integer()();
  TextColumn get paymentMode => text()();
  TextColumn get reference => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get receiptUri => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Payouts extends Table {
  TextColumn get id => text()();
  TextColumn get cycleId =>
      text().references(KittyCycles, #id, onDelete: KeyAction.cascade)();
  IntColumn get amountPaise => integer()();
  IntColumn get paidAt => integer()();
  TextColumn get paymentMode => text()();
  TextColumn get status => text().withDefault(const Constant('paid'))();
  TextColumn get receiptUri => text().nullable()();
  TextColumn get signatureUri => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {cycleId},
  ];
}

@TableIndex(
  name: 'payout_allocations_slot_holder',
  columns: {#slotHolderId, #payoutId},
)
class PayoutAllocations extends Table {
  TextColumn get id => text()();
  TextColumn get payoutId =>
      text().references(Payouts, #id, onDelete: KeyAction.cascade)();
  TextColumn get slotHolderId =>
      text().references(SlotHolders, #id, onDelete: KeyAction.restrict)();
  IntColumn get amountPaise => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {payoutId, slotHolderId},
  ];
}

class RetailValuations extends Table {
  TextColumn get id => text()();
  TextColumn get cycleId =>
      text().references(KittyCycles, #id, onDelete: KeyAction.cascade)();
  TextColumn get slotId =>
      text().references(KittySlots, #id, onDelete: KeyAction.restrict)();
  IntColumn get goldRatePaisePerGram => integer().nullable()();
  IntColumn get lockedWeightMilliGrams => integer().nullable()();
  IntColumn get cashValuePaise => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {cycleId, slotId},
  ];
}

class DividendEntries extends Table {
  TextColumn get id => text()();
  TextColumn get cycleId =>
      text().references(KittyCycles, #id, onDelete: KeyAction.cascade)();
  TextColumn get recipientType => text()();
  TextColumn get recipientId => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get disposition => text()();
  TextColumn get dueId => text().nullable().references(
    InstallmentDues,
    #id,
    onDelete: KeyAction.setNull,
  )();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@TableIndex(
  name: 'member_reliability_member_time',
  columns: {#memberId, #createdAt},
)
class MemberReliability extends Table {
  TextColumn get id => text()();
  TextColumn get memberId =>
      text().references(Members, #id, onDelete: KeyAction.cascade)();
  TextColumn get kittyId =>
      text().nullable().references(Kitties, #id, onDelete: KeyAction.setNull)();
  TextColumn get tag => text()();
  TextColumn get note => text().nullable()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@TableIndex(
  name: 'audit_entity_time',
  columns: {#entityType, #entityId, #createdAt},
)
class AuditEntries extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get action => text()();
  TextColumn get payloadJson => text()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Kitties,
    Members,
    KittySlots,
    SlotHolders,
    KittyCycles,
    InstallmentDues,
    Payments,
    Payouts,
    PayoutAllocations,
    RetailValuations,
    DividendEntries,
    MemberReliability,
    AuditEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => _databaseSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
    onUpgrade: (migrator, from, to) async {
      if (from > to) {
        throw StateError(
          'Unsupported downgrade: database schema $from is newer than '
          'application schema $to.',
        );
      }
      if (from < 2) {
        await customStatement(
          'CREATE INDEX IF NOT EXISTS kitties_status_created '
          'ON kitties (status, created_at)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS members_name ON members (name)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS slot_holders_member '
          'ON slot_holders (member_id, slot_id)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS payout_allocations_slot_holder '
          'ON payout_allocations (slot_holder_id, payout_id)',
        );
        await customStatement(
          'CREATE INDEX IF NOT EXISTS member_reliability_member_time '
          'ON member_reliability (member_id, created_at)',
        );
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      final result = await customSelect('PRAGMA foreign_keys').getSingle();
      if (result.read<int>('foreign_keys') != 1) {
        throw StateError('SQLite foreign-key enforcement is unavailable.');
      }
      final integrity = await customSelect('PRAGMA integrity_check').get();
      if (integrity.length != 1 ||
          integrity.single.read<String>('integrity_check') != 'ok') {
        throw StateError(
          'SQLite integrity validation failed. Existing data was not reset.',
        );
      }
    },
  );
}

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'kitty_manager',
    native: DriftNativeOptions(
      databasePath: () async {
        final directory = await getApplicationDocumentsDirectory();
        return '${directory.path}${Platform.pathSeparator}kitty_manager.sqlite';
      },
      setup: (database) {
        final databaseList = database.select('PRAGMA database_list');
        final mainDatabase = databaseList.firstWhere(
          (row) => row['name'] == 'main',
          orElse: () => databaseList.first,
        );
        final databasePath = mainDatabase['file'] as String?;
        if (databasePath == null || databasePath.isEmpty) {
          return;
        }

        final versionRows = database.select('PRAGMA user_version');
        final fromVersion = versionRows.isEmpty
            ? 0
            : versionRows.first['user_version'] as int;
        if (fromVersion > _databaseSchemaVersion) {
          throw StateError(
            'Unsupported database schema $fromVersion. '
            'This application supports schema $_databaseSchemaVersion or older.',
          );
        }
        if (fromVersion > 0 && fromVersion < _databaseSchemaVersion) {
          database.execute('PRAGMA wal_checkpoint(FULL)');
          DatabaseBackupSupport.createPreMigrationBackup(
            databaseFile: File(databasePath),
            fromVersion: fromVersion,
            toVersion: _databaseSchemaVersion,
          );
        }
      },
    ),
  );
}
