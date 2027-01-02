import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';
import '../corrections/financial_correction.dart';
import '../ledger/payment_repository.dart';

class PayoutHolder {
  const PayoutHolder({
    required this.id,
    required this.memberId,
    required this.memberName,
    required this.shareBasisPoints,
  });

  final String id;
  final String memberId;
  final String memberName;
  final int shareBasisPoints;
}

class PayoutSlotOption {
  const PayoutSlotOption({
    required this.id,
    required this.slotNumber,
    required this.holders,
  });

  final String id;
  final int slotNumber;
  final List<PayoutHolder> holders;
}

class PayoutCycleSummary {
  const PayoutCycleSummary({
    required this.id,
    required this.cycleNumber,
    required this.dueAt,
    required this.expectedAmountPaise,
    required this.slotOptions,
    required this.payout,
    required this.payoutSlotId,
    required this.payoutSlotNumber,
    required this.allocationsByHolderId,
  });

  final String id;
  final int cycleNumber;
  final DateTime dueAt;
  final int? expectedAmountPaise;
  final List<PayoutSlotOption> slotOptions;
  final Payout? payout;
  final String? payoutSlotId;
  final int? payoutSlotNumber;
  final Map<String, int> allocationsByHolderId;
}

class MemberPayoutActivity {
  const MemberPayoutActivity({
    required this.kittyId,
    required this.kittyName,
    required this.cycleNumber,
    required this.slotNumber,
    required this.payout,
    required this.allocationPaise,
  });

  final String kittyId;
  final String kittyName;
  final int cycleNumber;
  final int slotNumber;
  final Payout payout;
  final int allocationPaise;
}

class PayoutRepository {
  PayoutRepository(this._database);

  final AppDatabase _database;

  Future<List<PayoutCycleSummary>> getCycles(String kittyId) async {
    final kitty = await (_database.select(
      _database.kitties,
    )..where((row) => row.id.equals(kittyId))).getSingleOrNull();
    if (kitty == null) throw ArgumentError('Kitty not found.');
    final cycles =
        await (_database.select(_database.kittyCycles)
              ..where((cycle) => cycle.kittyId.equals(kittyId))
              ..orderBy([(cycle) => OrderingTerm.asc(cycle.cycleNumber)]))
            .get();
    final activeSlotCount = await _activeSlotCount(kittyId);
    final results = <PayoutCycleSummary>[];
    for (final cycle in cycles) {
      final expectedAmountPaise = switch (kitty.mode) {
        'luckyDraw' => kitty.installmentPaise * activeSlotCount,
        'auction' => cycle.payoutPaise,
        _ => null,
      };
      final slotOptions = await _slotOptions(
        kittyId: kittyId,
        mode: kitty.mode,
        winnerMemberId: cycle.winnerMemberId,
        isAuctionSettled: cycle.bidDiscountPaise != null,
      );
      final payout = await (_database.select(
        _database.payouts,
      )..where((row) => row.cycleId.equals(cycle.id))).getSingleOrNull();
      final allocations = payout == null
          ? const <String, int>{}
          : await _allocationsByHolder(payout.id);
      final payoutSlot = cycle.winnerSlotId == null
          ? null
          : await (_database.select(_database.kittySlots)
                  ..where((slot) => slot.id.equals(cycle.winnerSlotId!)))
                .getSingleOrNull();
      results.add(
        PayoutCycleSummary(
          id: cycle.id,
          cycleNumber: cycle.cycleNumber,
          dueAt: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
          expectedAmountPaise: expectedAmountPaise,
          slotOptions: slotOptions,
          payout: payout,
          payoutSlotId: cycle.winnerSlotId,
          payoutSlotNumber: payoutSlot?.slotNumber,
          allocationsByHolderId: allocations,
        ),
      );
    }
    return results;
  }

  Future<List<MemberPayoutActivity>> getActivitiesForMember(
    String memberId,
  ) async {
    final query =
        _database.select(_database.payouts).join([
            innerJoin(
              _database.payoutAllocations,
              _database.payoutAllocations.payoutId.equalsExp(
                _database.payouts.id,
              ),
            ),
            innerJoin(
              _database.slotHolders,
              _database.slotHolders.id.equalsExp(
                _database.payoutAllocations.slotHolderId,
              ),
            ),
            innerJoin(
              _database.kittySlots,
              _database.kittySlots.id.equalsExp(_database.slotHolders.slotId),
            ),
            innerJoin(
              _database.kittyCycles,
              _database.kittyCycles.id.equalsExp(_database.payouts.cycleId),
            ),
            innerJoin(
              _database.kitties,
              _database.kitties.id.equalsExp(_database.kittyCycles.kittyId),
            ),
          ])
          ..where(_database.slotHolders.memberId.equals(memberId))
          ..orderBy([
            OrderingTerm.desc(_database.payouts.paidAt),
            OrderingTerm.asc(_database.kitties.name),
          ]);

    return (await query.get())
        .map((row) {
          final payout = row.readTable(_database.payouts);
          final allocation = row.readTable(_database.payoutAllocations);
          final slot = row.readTable(_database.kittySlots);
          final cycle = row.readTable(_database.kittyCycles);
          final kitty = row.readTable(_database.kitties);
          return MemberPayoutActivity(
            kittyId: kitty.id,
            kittyName: kitty.name,
            cycleNumber: cycle.cycleNumber,
            slotNumber: slot.slotNumber,
            payout: payout,
            allocationPaise: allocation.amountPaise,
          );
        })
        .toList(growable: false);
  }

  Future<Payout> recordPayout({
    required String cycleId,
    required String slotId,
    required DateTime paidAt,
    required PaymentMode paymentMode,
    required Map<String, int> allocationsByHolderId,
    String? receiptUri,
    String? signatureUri,
    bool confirmedCorrection = false,
  }) {
    return _database.transaction(() async {
      final cycle = await (_database.select(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).getSingleOrNull();
      if (cycle == null) throw ArgumentError('Payout cycle not found.');
      final kitty = await (_database.select(
        _database.kitties,
      )..where((row) => row.id.equals(cycle.kittyId))).getSingle();
      final activeSlotCount = await _activeSlotCount(kitty.id);
      if (activeSlotCount == 0) {
        throw StateError('Enroll an active slot before recording a payout.');
      }
      final payoutAmountPaise = switch (kitty.mode) {
        'luckyDraw' => kitty.installmentPaise * activeSlotCount,
        'auction' =>
          cycle.bidDiscountPaise == null
              ? throw StateError('Record the winning bid before its payout.')
              : cycle.payoutPaise ??
                    (throw StateError('The auction payout amount is missing.')),
        _ => throw ArgumentError(
          'Payouts are only available for Lucky Draw and Auction kitties.',
        ),
      };
      final existing = await (_database.select(
        _database.payouts,
      )..where((row) => row.cycleId.equals(cycleId))).getSingleOrNull();
      if (existing != null && !confirmedCorrection) {
        throw StateError(
          'This payout already exists; confirm the correction before editing it.',
        );
      }

      final options = await _slotOptions(
        kittyId: kitty.id,
        mode: kitty.mode,
        winnerMemberId: cycle.winnerMemberId,
        isAuctionSettled: cycle.bidDiscountPaise != null,
      );
      final matchingSlots = options
          .where((option) => option.id == slotId)
          .toList(growable: false);
      if (matchingSlots.isEmpty) {
        throw ArgumentError(
          "Choose an active slot eligible for this cycle's winner.",
        );
      }
      final slot = matchingSlots.single;
      final holderIds = slot.holders.map((holder) => holder.id).toSet();
      if (allocationsByHolderId.keys.toSet().difference(holderIds).isNotEmpty ||
          holderIds.difference(allocationsByHolderId.keys.toSet()).isNotEmpty) {
        throw ArgumentError(
          'Enter an allocation for every holder in the selected slot.',
        );
      }
      if (allocationsByHolderId.values.any((amount) => amount < 0)) {
        throw ArgumentError('Payout allocations cannot be negative.');
      }
      final allocatedPaise = allocationsByHolderId.values.fold<int>(
        0,
        (total, amount) => total + amount,
      );
      if (allocatedPaise != payoutAmountPaise) {
        throw ArgumentError(
          'Holder allocations must total $payoutAmountPaise paise.',
        );
      }

      final payoutId = existing?.id ?? generateId();
      final before = existing == null
          ? null
          : await _payoutSnapshot(
              payout: existing,
              slotNumber: cycle.winnerSlotId == null
                  ? null
                  : await _slotNumber(cycle.winnerSlotId!),
            );
      if (existing == null) {
        await _database
            .into(_database.payouts)
            .insert(
              PayoutsCompanion.insert(
                id: payoutId,
                cycleId: cycleId,
                amountPaise: payoutAmountPaise,
                paidAt: paidAt.toUtc().millisecondsSinceEpoch,
                paymentMode: paymentMode.name,
                status: const Value('paid'),
                receiptUri: Value(receiptUri),
                signatureUri: Value(signatureUri),
              ),
            );
      } else {
        await (_database.update(
          _database.payouts,
        )..where((row) => row.id.equals(existing.id))).write(
          PayoutsCompanion(
            amountPaise: Value(payoutAmountPaise),
            paidAt: Value(paidAt.toUtc().millisecondsSinceEpoch),
            paymentMode: Value(paymentMode.name),
            status: const Value('paid'),
            receiptUri: Value(receiptUri),
            signatureUri: Value(signatureUri),
          ),
        );
        await (_database.delete(
          _database.payoutAllocations,
        )..where((row) => row.payoutId.equals(existing.id))).go();
      }
      for (final entry in allocationsByHolderId.entries) {
        await _database
            .into(_database.payoutAllocations)
            .insert(
              PayoutAllocationsCompanion.insert(
                id: generateId(),
                payoutId: payoutId,
                slotHolderId: entry.key,
                amountPaise: entry.value,
              ),
            );
      }
      await (_database.update(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).write(
        KittyCyclesCompanion(
          winnerSlotId: Value(slot.id),
          payoutPaise: Value(payoutAmountPaise),
          payoutStatus: const Value('paid'),
          payoutAt: Value(paidAt.toUtc().millisecondsSinceEpoch),
        ),
      );
      final after = {
        'amountPaise': payoutAmountPaise,
        'paidAt': paidAt.toUtc().toIso8601String(),
        'paymentMode': paymentMode.name,
        'status': 'paid',
        'slotId': slot.id,
        'slotNumber': slot.slotNumber,
        'allocationsByHolderId': allocationsByHolderId,
        'receiptUri': receiptUri,
        'signatureUri': signatureUri,
      };
      await _writeAudit(
        cycleId: cycleId,
        action: existing == null ? 'payout_recorded' : 'payout_corrected',
        before: before,
        after: after,
      );
      return (await (_database.select(
        _database.payouts,
      )..where((row) => row.id.equals(payoutId))).getSingle());
    });
  }

  Future<FinancialCorrectionPreview> previewPayoutCorrection({
    required String cycleId,
  }) async {
    final cycle = await (_database.select(
      _database.kittyCycles,
    )..where((row) => row.id.equals(cycleId))).getSingleOrNull();
    if (cycle == null) throw ArgumentError('Payout cycle not found.');
    final payout = await (_database.select(
      _database.payouts,
    )..where((row) => row.cycleId.equals(cycleId))).getSingleOrNull();
    if (payout == null) throw StateError('No payout exists for this cycle.');
    final allocations = await _allocationsByHolder(payout.id);
    return FinancialCorrectionPreview(
      original: {
        'amountPaise': payout.amountPaise,
        'paidAt': DateTime.fromMillisecondsSinceEpoch(
          payout.paidAt,
          isUtc: true,
        ).toIso8601String(),
        'paymentMode': payout.paymentMode,
        'allocationsByHolderId': allocations,
        'receiptUri': payout.receiptUri,
        'signatureUri': payout.signatureUri,
      },
      corrected: const {},
      affectedEntities: [
        'cycle:${cycle.id}',
        'payout:${payout.id}',
        'allocations:${payout.id}',
      ],
    );
  }

  Future<Payout> correctPayout({
    required String cycleId,
    required String slotId,
    required int amountPaise,
    required DateTime paidAt,
    required PaymentMode paymentMode,
    required Map<String, int> allocationsByHolderId,
    required String reason,
    String? receiptUri,
    String? signatureUri,
  }) async {
    if (reason.trim().isEmpty) {
      throw ArgumentError('Enter a reason for the correction.');
    }
    if (amountPaise < 0) {
      throw ArgumentError('Payout amount cannot be negative.');
    }
    final allocatedPaise = allocationsByHolderId.values.fold<int>(
      0,
      (total, amount) => total + amount,
    );
    if (allocatedPaise != amountPaise) {
      throw ArgumentError('Holder allocations must total the payout amount.');
    }
    if (allocationsByHolderId.values.any((amount) => amount < 0)) {
      throw ArgumentError('Payout allocations cannot be negative.');
    }
    return _database.transaction(() async {
      final cycle = await (_database.select(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).getSingleOrNull();
      if (cycle == null) throw ArgumentError('Payout cycle not found.');
      final existing = await (_database.select(
        _database.payouts,
      )..where((row) => row.cycleId.equals(cycleId))).getSingleOrNull();
      if (existing == null) {
        throw StateError('No payout exists for this cycle.');
      }
      final kitty = await (_database.select(
        _database.kitties,
      )..where((row) => row.id.equals(cycle.kittyId))).getSingle();
      final options = await _slotOptions(
        kittyId: kitty.id,
        mode: kitty.mode,
        winnerMemberId: cycle.winnerMemberId,
        isAuctionSettled: cycle.bidDiscountPaise != null,
      );
      final slotMatches = options
          .where((option) => option.id == slotId)
          .toList(growable: false);
      if (slotMatches.length != 1) {
        throw ArgumentError('Choose an active slot eligible for this cycle.');
      }
      final holderIds = slotMatches.single.holders
          .map((holder) => holder.id)
          .toSet();
      if (holderIds.length != allocationsByHolderId.length ||
          holderIds.difference(allocationsByHolderId.keys.toSet()).isNotEmpty) {
        throw ArgumentError('Enter an allocation for every holder.');
      }
      final before = await _payoutSnapshot(
        payout: existing,
        slotNumber: cycle.winnerSlotId == null
            ? null
            : await _slotNumber(cycle.winnerSlotId!),
      );
      await (_database.update(
        _database.payouts,
      )..where((row) => row.id.equals(existing.id))).write(
        PayoutsCompanion(
          amountPaise: Value(amountPaise),
          paidAt: Value(paidAt.toUtc().millisecondsSinceEpoch),
          paymentMode: Value(paymentMode.name),
          status: const Value('paid'),
          receiptUri: Value(receiptUri),
          signatureUri: Value(signatureUri),
        ),
      );
      await (_database.delete(
        _database.payoutAllocations,
      )..where((row) => row.payoutId.equals(existing.id))).go();
      for (final entry in allocationsByHolderId.entries) {
        await _database
            .into(_database.payoutAllocations)
            .insert(
              PayoutAllocationsCompanion.insert(
                id: generateId(),
                payoutId: existing.id,
                slotHolderId: entry.key,
                amountPaise: entry.value,
              ),
            );
      }
      await (_database.update(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).write(
        KittyCyclesCompanion(
          winnerSlotId: Value(slotId),
          payoutPaise: Value(amountPaise),
          payoutStatus: const Value('paid'),
          payoutAt: Value(paidAt.toUtc().millisecondsSinceEpoch),
        ),
      );
      await _database
          .into(_database.auditEntries)
          .insert(
            AuditEntriesCompanion.insert(
              id: generateId(),
              entityType: 'payout',
              entityId: existing.id,
              action: 'payout_corrected',
              payloadJson: jsonEncode({
                'reason': reason,
                'before': before,
                'after': {
                  'amountPaise': amountPaise,
                  'paidAt': paidAt.toUtc().toIso8601String(),
                  'paymentMode': paymentMode.name,
                  'status': 'paid',
                  'slotId': slotId,
                  'slotNumber': slotMatches.single.slotNumber,
                  'allocationsByHolderId': allocationsByHolderId,
                  'receiptUri': receiptUri,
                  'signatureUri': signatureUri,
                },
                'affectedEntities': [
                  'cycle:$cycleId',
                  'payout:${existing.id}',
                  'allocations:${existing.id}',
                ],
                'recordedAt': DateTime.now().toUtc().toIso8601String(),
              }),
              createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
            ),
          );
      return (await (_database.select(
        _database.payouts,
      )..where((row) => row.id.equals(existing.id))).getSingle());
    });
  }

  Future<void> reversePayout({
    required String cycleId,
    required String reason,
  }) async {
    if (reason.trim().isEmpty) {
      throw ArgumentError('Enter a reason for the reversal.');
    }
    await _database.transaction(() async {
      final cycle = await (_database.select(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).getSingleOrNull();
      if (cycle == null) throw ArgumentError('Payout cycle not found.');
      final payout = await (_database.select(
        _database.payouts,
      )..where((row) => row.cycleId.equals(cycleId))).getSingleOrNull();
      if (payout == null) throw StateError('No payout exists for this cycle.');
      final before = await _payoutSnapshot(
        payout: payout,
        slotNumber: cycle.winnerSlotId == null
            ? null
            : await _slotNumber(cycle.winnerSlotId!),
      );
      await (_database.delete(
        _database.payoutAllocations,
      )..where((row) => row.payoutId.equals(payout.id))).go();
      await (_database.delete(
        _database.payouts,
      )..where((row) => row.id.equals(payout.id))).go();
      await (_database.update(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).write(
        KittyCyclesCompanion(
          winnerSlotId: const Value(null),
          payoutPaise: const Value(null),
          payoutStatus: const Value('pending'),
          payoutAt: const Value(null),
        ),
      );
      await _database
          .into(_database.auditEntries)
          .insert(
            AuditEntriesCompanion.insert(
              id: generateId(),
              entityType: 'payout',
              entityId: payout.id,
              action: 'payout_reversed',
              payloadJson: jsonEncode({
                'reason': reason,
                'before': before,
                'after': {
                  'status': 'reversed',
                  'payoutPaise': null,
                  'payoutStatus': 'pending',
                },
                'affectedEntities': ['cycle:$cycleId', 'payout:${payout.id}'],
                'recordedAt': DateTime.now().toUtc().toIso8601String(),
              }),
              createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
            ),
          );
    });
  }

  Future<int> _activeSlotCount(String kittyId) async {
    final slots =
        await (_database.select(_database.kittySlots)..where(
              (slot) => Expression.and([
                slot.kittyId.equals(kittyId),
                slot.isActive.equals(true),
              ]),
            ))
            .get();
    return slots.length;
  }

  Future<List<PayoutSlotOption>> _slotOptions({
    required String kittyId,
    required String mode,
    required String? winnerMemberId,
    required bool isAuctionSettled,
  }) async {
    if (mode == 'luckyDraw' && winnerMemberId == null) {
      return const [];
    }
    if (mode == 'auction' && !isAuctionSettled) {
      return const [];
    }
    if (mode != 'luckyDraw' && mode != 'auction') return const [];

    final slots =
        await (_database.select(_database.kittySlots)
              ..where(
                (slot) => Expression.and([
                  slot.kittyId.equals(kittyId),
                  slot.isActive.equals(true),
                ]),
              )
              ..orderBy([(slot) => OrderingTerm.asc(slot.slotNumber)]))
            .get();
    final results = <PayoutSlotOption>[];
    for (final slot in slots) {
      final query = _database.select(_database.slotHolders).join([
        innerJoin(
          _database.members,
          _database.members.id.equalsExp(_database.slotHolders.memberId),
        ),
      ])..where(_database.slotHolders.slotId.equals(slot.id));
      final holders = (await query.get())
          .map((row) {
            final holder = row.readTable(_database.slotHolders);
            final member = row.readTable(_database.members);
            return PayoutHolder(
              id: holder.id,
              memberId: holder.memberId,
              memberName: member.name,
              shareBasisPoints: holder.shareBasisPoints,
            );
          })
          .toList(growable: false);
      if (holders.isEmpty ||
          (mode == 'luckyDraw' &&
              !holders.any((holder) => holder.memberId == winnerMemberId))) {
        continue;
      }
      results.add(
        PayoutSlotOption(
          id: slot.id,
          slotNumber: slot.slotNumber,
          holders: holders,
        ),
      );
    }
    return results;
  }

  Future<Map<String, int>> _allocationsByHolder(String payoutId) async {
    final rows = await (_database.select(
      _database.payoutAllocations,
    )..where((row) => row.payoutId.equals(payoutId))).get();
    return {for (final row in rows) row.slotHolderId: row.amountPaise};
  }

  Future<int?> _slotNumber(String slotId) async {
    final slot = await (_database.select(
      _database.kittySlots,
    )..where((row) => row.id.equals(slotId))).getSingleOrNull();
    return slot?.slotNumber;
  }

  Future<Map<String, Object?>> _payoutSnapshot({
    required Payout payout,
    required int? slotNumber,
  }) async {
    final allocations = await _allocationsByHolder(payout.id);
    return {
      'amountPaise': payout.amountPaise,
      'paidAt': DateTime.fromMillisecondsSinceEpoch(
        payout.paidAt,
        isUtc: true,
      ).toIso8601String(),
      'paymentMode': payout.paymentMode,
      'status': payout.status,
      'slotNumber': slotNumber,
      'allocationsByHolderId': allocations,
      'receiptUri': payout.receiptUri,
      'signatureUri': payout.signatureUri,
    };
  }

  Future<void> _writeAudit({
    required String cycleId,
    required String action,
    required Map<String, Object?>? before,
    required Map<String, Object?> after,
  }) {
    return _database
        .into(_database.auditEntries)
        .insert(
          AuditEntriesCompanion.insert(
            id: generateId(),
            entityType: 'payout',
            entityId: cycleId,
            action: action,
            payloadJson: jsonEncode({
              'before': before,
              'after': after,
              'recordedAt': DateTime.now().toUtc().toIso8601String(),
            }),
            createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
          ),
        );
  }
}
