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

class KittySlotHolderDetails {
  const KittySlotHolderDetails({
    required this.slotId,
    required this.slotNumber,
    required this.isSlotActive,
    required this.memberId,
    required this.memberName,
    required this.shareBasisPoints,
  });

  final String slotId;
  final int slotNumber;
  final bool isSlotActive;
  final String memberId;
  final String memberName;
  final int shareBasisPoints;
}

class MemberKittySlotDetails {
  const MemberKittySlotDetails({
    required this.kittyId,
    required this.kittyName,
    required this.kittyMode,
    required this.kittyStatus,
    required this.slotId,
    required this.slotNumber,
    required this.isSlotActive,
    required this.shareBasisPoints,
  });

  final String kittyId;
  final String kittyName;
  final String kittyMode;
  final String kittyStatus;
  final String slotId;
  final int slotNumber;
  final bool isSlotActive;
  final int shareBasisPoints;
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
      final dues = <Insertable<InstallmentDue>>[];
      for (final cycle in cycles) {
        final slotAmount = cycle.isFreeInstallment ? 0 : kitty.installmentPaise;
        final shares = calculateInstallmentShares(
          amountPaise: slotAmount,
          holders: holders,
        );
        for (final share in shares) {
          dues.add(
            InstallmentDuesCompanion.insert(
              id: generateId(),
              cycleId: cycle.id,
              slotHolderId: holderIds[share.memberId]!,
              amountPaise: share.amountPaise,
            ),
          );
        }
      }
      if (dues.isNotEmpty) {
        await _database.batch((batch) {
          batch.insertAll(_database.installmentDues, dues);
        });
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

  Future<int> getNextSlotNumber(String kittyId) async {
    final slots = await getSlots(kittyId);
    final usedNumbers = slots.map((slot) => slot.slotNumber).toSet();
    var nextNumber = 1;
    while (usedNumbers.contains(nextNumber)) {
      nextNumber++;
    }
    return nextNumber;
  }

  Future<List<SlotHolder>> getHolders(String slotId) {
    return (_database.select(
      _database.slotHolders,
    )..where((holder) => holder.slotId.equals(slotId))).get();
  }

  Future<List<KittySlotHolderDetails>> getSlotHoldersForKitty(
    String kittyId,
  ) async {
    final query =
        _database.select(_database.kittySlots).join([
            innerJoin(
              _database.slotHolders,
              _database.slotHolders.slotId.equalsExp(_database.kittySlots.id),
            ),
            innerJoin(
              _database.members,
              _database.members.id.equalsExp(_database.slotHolders.memberId),
            ),
          ])
          ..where(_database.kittySlots.kittyId.equals(kittyId))
          ..orderBy([
            OrderingTerm.asc(_database.kittySlots.slotNumber),
            OrderingTerm.asc(_database.members.name),
          ]);

    return (await query.get())
        .map((row) {
          final slot = row.readTable(_database.kittySlots);
          final holder = row.readTable(_database.slotHolders);
          final member = row.readTable(_database.members);
          return KittySlotHolderDetails(
            slotId: slot.id,
            slotNumber: slot.slotNumber,
            isSlotActive: slot.isActive,
            memberId: member.id,
            memberName: member.name,
            shareBasisPoints: holder.shareBasisPoints,
          );
        })
        .toList(growable: false);
  }

  Future<List<MemberKittySlotDetails>> getSlotHoldersForMember(
    String memberId,
  ) async {
    final query =
        _database.select(_database.slotHolders).join([
            innerJoin(
              _database.kittySlots,
              _database.kittySlots.id.equalsExp(_database.slotHolders.slotId),
            ),
            innerJoin(
              _database.kitties,
              _database.kitties.id.equalsExp(_database.kittySlots.kittyId),
            ),
          ])
          ..where(_database.slotHolders.memberId.equals(memberId))
          ..orderBy([
            OrderingTerm.asc(_database.kitties.name),
            OrderingTerm.asc(_database.kittySlots.slotNumber),
          ]);

    return (await query.get())
        .map((row) {
          final holder = row.readTable(_database.slotHolders);
          final slot = row.readTable(_database.kittySlots);
          final kitty = row.readTable(_database.kitties);
          return MemberKittySlotDetails(
            kittyId: kitty.id,
            kittyName: kitty.name,
            kittyMode: kitty.mode,
            kittyStatus: kitty.status,
            slotId: slot.id,
            slotNumber: slot.slotNumber,
            isSlotActive: slot.isActive,
            shareBasisPoints: holder.shareBasisPoints,
          );
        })
        .toList(growable: false);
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
