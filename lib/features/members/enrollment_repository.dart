import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';

class SlotHolderInput {
  const SlotHolderInput({
    required this.memberId,
    required this.shareBasisPoints,
  });

  final String memberId;
  final int shareBasisPoints;
}

class SlotInstallmentShare {
  const SlotInstallmentShare({
    required this.memberId,
    required this.amountPaise,
  });

  final String memberId;
  final int amountPaise;
}

class EnrollmentRepository {
  EnrollmentRepository(this._database);

  final AppDatabase _database;

  Future<String> createSlot({
    required String kittyId,
    required int slotNumber,
    required List<SlotHolderInput> holders,
  }) async {
    if (slotNumber < 1) {
      throw ArgumentError.value(slotNumber, 'slotNumber', 'Must be positive.');
    }
    _validateHolders(holders);

    return _database.transaction(() async {
      final kitty = await (_database.select(
        _database.kitties,
      )..where((row) => row.id.equals(kittyId))).getSingleOrNull();
      if (kitty == null) {
        throw ArgumentError.value(kittyId, 'kittyId', 'Kitty not found.');
      }

      final slotId = generateId();
      await _database
          .into(_database.kittySlots)
          .insert(
            KittySlotsCompanion.insert(
              id: slotId,
              kittyId: kittyId,
              slotNumber: slotNumber,
            ),
          );
      final holderIds = <String, String>{};
      for (final holder in holders) {
        final holderId = generateId();
        holderIds[holder.memberId] = holderId;
        await _database
            .into(_database.slotHolders)
            .insert(
              SlotHoldersCompanion.insert(
                id: holderId,
                slotId: slotId,
                memberId: holder.memberId,
                shareBasisPoints: holder.shareBasisPoints,
              ),
            );
      }

      final cycles = await (_database.select(
        _database.kittyCycles,
      )..where((cycle) => cycle.kittyId.equals(kittyId))).get();
      for (final cycle in cycles) {
        final slotAmount = cycle.isFreeInstallment ? 0 : kitty.installmentPaise;
        final shares = calculateInstallmentShares(
          amountPaise: slotAmount,
          holders: holders,
        );
        for (final share in shares) {
          await _database
              .into(_database.installmentDues)
              .insert(
                InstallmentDuesCompanion.insert(
                  id: generateId(),
                  cycleId: cycle.id,
                  slotHolderId: holderIds[share.memberId]!,
                  amountPaise: share.amountPaise,
                ),
              );
        }
      }
      return slotId;
    });
  }

  Future<List<KittySlot>> getSlots(String kittyId) {
    return (_database.select(_database.kittySlots)
          ..where((slot) => slot.kittyId.equals(kittyId))
          ..orderBy([(slot) => OrderingTerm.asc(slot.slotNumber)]))
        .get();
  }

  Future<List<SlotHolder>> getHolders(String slotId) {
    return (_database.select(
      _database.slotHolders,
    )..where((holder) => holder.slotId.equals(slotId))).get();
  }

  void _validateHolders(List<SlotHolderInput> holders) {
    if (holders.isEmpty) {
      throw ArgumentError('A slot must have at least one member.');
    }
    final memberIds = holders.map((holder) => holder.memberId).toSet();
    if (memberIds.length != holders.length) {
      throw ArgumentError('A member can only be listed once in a slot.');
    }
    if (holders.any((holder) => holder.shareBasisPoints <= 0)) {
      throw ArgumentError('Each member share must be greater than zero.');
    }
    final totalShare = holders.fold<int>(
      0,
      (total, holder) => total + holder.shareBasisPoints,
    );
    if (totalShare != 10000) {
      throw ArgumentError('Shared-slot ratios must total 100%.');
    }
  }
}

List<SlotInstallmentShare> calculateInstallmentShares({
  required int amountPaise,
  required List<SlotHolderInput> holders,
}) {
  if (amountPaise < 0) {
    throw ArgumentError.value(amountPaise, 'amountPaise');
  }
  if (holders.isEmpty ||
      holders.any((holder) => holder.shareBasisPoints <= 0) ||
      holders.fold<int>(
            0,
            (total, holder) => total + holder.shareBasisPoints,
          ) !=
          10000) {
    throw ArgumentError('Shared-slot ratios must be positive and total 100%.');
  }

  final sortedHolders = [...holders]
    ..sort((left, right) => left.memberId.compareTo(right.memberId));
  final allocations = <String, int>{};
  var allocated = 0;
  for (final holder in sortedHolders) {
    final share = amountPaise * holder.shareBasisPoints ~/ 10000;
    allocations[holder.memberId] = share;
    allocated += share;
  }
  var remainder = amountPaise - allocated;
  for (var index = 0; remainder > 0; index++, remainder--) {
    final holder = sortedHolders[index % sortedHolders.length];
    allocations[holder.memberId] = allocations[holder.memberId]! + 1;
  }

  return sortedHolders
      .map(
        (holder) => SlotInstallmentShare(
          memberId: holder.memberId,
          amountPaise: allocations[holder.memberId]!,
        ),
      )
      .toList(growable: false);
}
