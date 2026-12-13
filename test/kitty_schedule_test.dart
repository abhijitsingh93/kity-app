import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/kitties/retail_valuation_repository.dart';

void main() {
  test('creates scheduled cycles with anchored monthly dates', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = KittyRepository(database);

    await repository.save(
      _kitty(
        id: 'monthly',
        mode: KittyMode.luckyDraw,
        firstDueDate: DateTime(2026, 1, 31),
      ),
    );

    final cycles =
        await (database.select(database.kittyCycles)
              ..where((cycle) => cycle.kittyId.equals('monthly'))
              ..orderBy([(cycle) => OrderingTerm.asc(cycle.cycleNumber)]))
            .get();
    expect(
      cycles.map((cycle) => DateTime.fromMillisecondsSinceEpoch(cycle.dueAt)),
      [DateTime(2026, 1, 31), DateTime(2026, 2, 28), DateTime(2026, 3, 31)],
    );
  });

  test('records retail bonus and zero-due free installment cycle', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = KittyRepository(database);

    await repository.save(
      _kitty(
        id: 'retail',
        mode: KittyMode.retailGold,
        retailBonusKind: RetailBonusKind.freeInstallment,
        redemptionMode: RedemptionMode.goldWeight,
      ),
    );

    final cycles = await repository.getCycles('retail');
    expect(cycles.last.isFreeInstallment, isTrue);
    expect(cycles.last.retailBonusPaise, 10000);
    expect(
      calculateRetailBonusPaise(
        _kitty(
          id: 'percent',
          mode: KittyMode.retailGold,
          retailBonusKind: RetailBonusKind.bonusPercent,
          retailBonusValue: 1000,
          redemptionMode: RedemptionMode.cashValue,
        ),
      ),
      3000,
    );
  });

  test('locks historical gold valuation snapshots', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kittyRepository = KittyRepository(database);
    await kittyRepository.save(
      _kitty(
        id: 'gold',
        mode: KittyMode.retailGold,
        redemptionMode: RedemptionMode.goldWeight,
      ),
    );
    await database
        .into(database.kittySlots)
        .insert(
          KittySlotsCompanion.insert(
            id: 'slot-1',
            kittyId: 'gold',
            slotNumber: 1,
          ),
        );
    await database
        .into(database.kittySlots)
        .insert(
          KittySlotsCompanion.insert(
            id: 'slot-2',
            kittyId: 'gold',
            slotNumber: 2,
          ),
        );
    final cycle =
        await (database.select(database.kittyCycles)
              ..where((row) => row.kittyId.equals('gold'))
              ..limit(1))
            .getSingle();
    final valuations = RetailValuationRepository(database);

    await valuations.recordGoldValue(
      cycleId: cycle.id,
      slotId: 'slot-1',
      goldRatePaisePerGram: 650000,
      lockedWeightMilliGrams: 250,
    );
    await expectLater(
      valuations.recordGoldValue(
        cycleId: cycle.id,
        slotId: 'slot-1',
        goldRatePaisePerGram: 700000,
        lockedWeightMilliGrams: 250,
      ),
      throwsStateError,
    );
    expect(
      (await valuations.find(
        cycleId: cycle.id,
        slotId: 'slot-1',
      ))?.goldRatePaisePerGram,
      650000,
    );
    await valuations.recordCashValue(
      cycleId: cycle.id,
      slotId: 'slot-2',
      cashValuePaise: 255000,
    );
    expect(
      (await valuations.find(
        cycleId: cycle.id,
        slotId: 'slot-2',
      ))?.cashValuePaise,
      255000,
    );
    final details = await valuations.getForKitty('gold');
    expect(details, hasLength(2));
    expect(
      details.map((detail) => '${detail.cycleNumber}:${detail.slotNumber}'),
      ['1:1', '1:2'],
    );
    expect(details.first.valuation.goldRatePaisePerGram, 650000);
    expect(details.last.valuation.cashValuePaise, 255000);
  });

  test('records redemption only after the configured cycle dates', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = KittyRepository(database);
    await repository.save(
      _kitty(
        id: 'redeemable',
        mode: KittyMode.retailGold,
        firstDueDate: DateTime(2025, 1, 1),
        redemptionMode: RedemptionMode.cashValue,
      ),
    );

    await repository.markRedeemed('redeemable', DateTime(2026, 1, 1));
    expect((await repository.findById('redeemable'))?.status, 'redeemed');
    expect(
      (await repository.findById('redeemable'))?.redeemedAt,
      DateTime(2026, 1, 1),
    );
  });
}

KittyRecord _kitty({
  required String id,
  required KittyMode mode,
  DateTime? firstDueDate,
  RetailBonusKind? retailBonusKind,
  int? retailBonusValue,
  RedemptionMode? redemptionMode,
}) {
  return KittyRecord(
    id: id,
    name: id,
    mode: mode,
    installmentPaise: 10000,
    cycleCount: 3,
    frequency: CycleFrequency.monthly,
    firstDueDate: firstDueDate ?? DateTime(2026, 1, 1),
    graceDays: 0,
    createdAt: DateTime(2025, 12, 1),
    retailBonusKind: mode == KittyMode.retailGold
        ? retailBonusKind ?? RetailBonusKind.bonusAmount
        : null,
    retailBonusValue: retailBonusValue ?? 0,
    redemptionMode: mode == KittyMode.retailGold
        ? redemptionMode ?? RedemptionMode.cashValue
        : null,
  );
}
