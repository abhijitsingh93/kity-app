import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';

class RetailValuationDetails {
  const RetailValuationDetails({
    required this.valuation,
    required this.cycleNumber,
    required this.slotNumber,
  });

  final RetailValuation valuation;
  final int cycleNumber;
  final int slotNumber;
}

class RetailValuationRepository {
  RetailValuationRepository(this._database);

  final AppDatabase _database;

  Future<void> recordCashValue({
    required String cycleId,
    required String slotId,
    required int cashValuePaise,
  }) async {
    if (cashValuePaise < 0) {
      throw ArgumentError.value(cashValuePaise, 'cashValuePaise');
    }
    await _save(
      cycleId: cycleId,
      slotId: slotId,
      cashValuePaise: cashValuePaise,
    );
  }

  Future<void> recordGoldValue({
    required String cycleId,
    required String slotId,
    required int goldRatePaisePerGram,
    required int lockedWeightMilliGrams,
  }) async {
    if (goldRatePaisePerGram <= 0 || lockedWeightMilliGrams <= 0) {
      throw ArgumentError('Gold rate and locked weight must be positive.');
    }
    await _save(
      cycleId: cycleId,
      slotId: slotId,
      goldRatePaisePerGram: goldRatePaisePerGram,
      lockedWeightMilliGrams: lockedWeightMilliGrams,
    );
  }

  Future<RetailValuation?> find({
    required String cycleId,
    required String slotId,
  }) {
    return (_database.select(_database.retailValuations)..where(
          (valuation) =>
              valuation.cycleId.equals(cycleId) &
              valuation.slotId.equals(slotId),
        ))
        .getSingleOrNull();
  }

  Future<List<RetailValuationDetails>> getForKitty(String kittyId) async {
    final query =
        _database.select(_database.retailValuations).join([
            innerJoin(
              _database.kittyCycles,
              _database.kittyCycles.id.equalsExp(
                _database.retailValuations.cycleId,
              ),
            ),
            innerJoin(
              _database.kittySlots,
              _database.kittySlots.id.equalsExp(
                _database.retailValuations.slotId,
              ),
            ),
          ])
          ..where(_database.kittyCycles.kittyId.equals(kittyId))
          ..orderBy([
            OrderingTerm.asc(_database.kittyCycles.cycleNumber),
            OrderingTerm.asc(_database.kittySlots.slotNumber),
          ]);

    return (await query.get())
        .map(
          (row) => RetailValuationDetails(
            valuation: row.readTable(_database.retailValuations),
            cycleNumber: row.readTable(_database.kittyCycles).cycleNumber,
            slotNumber: row.readTable(_database.kittySlots).slotNumber,
          ),
        )
        .toList(growable: false);
  }

  Future<void> _save({
    required String cycleId,
    required String slotId,
    int? goldRatePaisePerGram,
    int? lockedWeightMilliGrams,
    int? cashValuePaise,
  }) async {
    final existing = await find(cycleId: cycleId, slotId: slotId);
    if (existing != null) {
      final sameValue =
          existing.goldRatePaisePerGram == goldRatePaisePerGram &&
          existing.lockedWeightMilliGrams == lockedWeightMilliGrams &&
          existing.cashValuePaise == cashValuePaise;
      if (sameValue) {
        return;
      }
      throw StateError('A recorded installment valuation cannot be changed.');
    }

    await _database
        .into(_database.retailValuations)
        .insert(
          RetailValuationsCompanion.insert(
            id: generateId(),
            cycleId: cycleId,
            slotId: slotId,
            goldRatePaisePerGram: Value(goldRatePaisePerGram),
            lockedWeightMilliGrams: Value(lockedWeightMilliGrams),
            cashValuePaise: Value(cashValuePaise),
          ),
        );
  }
}
