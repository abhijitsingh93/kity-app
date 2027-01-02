import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';
import '../kitties/kitty_model.dart';
import '../corrections/financial_correction.dart';
import 'auction_calculator.dart';

class AuctionCycle {
  const AuctionCycle({
    required this.id,
    required this.cycleNumber,
    required this.dueAt,
    required this.activeSlotCount,
    required this.totalPotPaise,
    required this.calculation,
    required this.disposition,
  });

  final String id;
  final int cycleNumber;
  final DateTime dueAt;
  final int activeSlotCount;
  final int totalPotPaise;
  final AuctionCalculation? calculation;
  final DividendDisposition disposition;
}

class AuctionSettlement {
  const AuctionSettlement({
    required this.cycleId,
    required this.cycleNumber,
    required this.calculation,
    required this.disposition,
  });

  final String cycleId;
  final int cycleNumber;
  final AuctionCalculation calculation;
  final DividendDisposition disposition;
}

class AuctionRepository {
  AuctionRepository(this._database);

  final AppDatabase _database;

  Future<List<AuctionCycle>> getCycles(String kittyId) async {
    final kitty = await _auctionKitty(kittyId);
    final slots =
        await (_database.select(_database.kittySlots)..where(
              (slot) => Expression.and([
                slot.kittyId.equals(kittyId),
                slot.isActive.equals(true),
              ]),
            ))
            .get();
    final cycles =
        await (_database.select(_database.kittyCycles)
              ..where((cycle) => cycle.kittyId.equals(kittyId))
              ..orderBy([(cycle) => OrderingTerm.asc(cycle.cycleNumber)]))
            .get();
    final disposition = _dividendDisposition(kitty);
    final slotIds = slots.map((slot) => slot.id).toList(growable: false);
    final holders = slotIds.isEmpty
        ? <SlotHolder>[]
        : await (_database.select(
            _database.slotHolders,
          )..where((holder) => holder.slotId.isIn(slotIds))).get();
    final basis = _dividendBasis(kitty);
    final recipientIds = basis == DividendBasis.members
        ? holders.map((holder) => holder.memberId).toSet().toList()
        : slotIds;
    final results = <AuctionCycle>[];
    for (final cycle in cycles) {
      final cycleDisposition = cycle.bidDiscountPaise == null
          ? disposition
          : await _settledDisposition(cycle.id);
      results.add(
        AuctionCycle(
          id: cycle.id,
          cycleNumber: cycle.cycleNumber,
          dueAt: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
          activeSlotCount: slots.length,
          totalPotPaise: kitty.installmentPaise * slots.length,
          calculation: cycle.bidDiscountPaise == null
              ? null
              : _calculationFor(kitty, cycle, slots.length, recipientIds),
          disposition: cycleDisposition,
        ),
      );
    }
    return results;
  }

  Future<AuctionSettlement> settleCycle({
    required String cycleId,
    required int discountPaise,
    DividendDisposition? dispositionOverride,
  }) {
    return _database.transaction(() async {
      final cycle = await (_database.select(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).getSingleOrNull();
      if (cycle == null) throw ArgumentError('Auction cycle not found.');
      final kitty = await _auctionKitty(cycle.kittyId);
      if (cycle.bidDiscountPaise != null) {
        throw StateError('This auction cycle has already been settled.');
      }

      final slots =
          await (_database.select(_database.kittySlots)..where(
                (slot) => Expression.and([
                  slot.kittyId.equals(kitty.id),
                  slot.isActive.equals(true),
                ]),
              ))
              .get();
      if (slots.isEmpty) {
        throw StateError('Enroll at least one active slot before settlement.');
      }
      final slotIds = slots.map((slot) => slot.id).toSet();
      final holders = await (_database.select(
        _database.slotHolders,
      )..where((holder) => holder.slotId.isIn(slotIds.toList()))).get();
      final basis = _dividendBasis(kitty);
      final recipients = basis == DividendBasis.members
          ? holders.map((holder) => holder.memberId).toSet().toList()
          : slots.map((slot) => slot.id).toList();
      final calculation = calculateAuctionSettlement(
        installmentPaise: kitty.installmentPaise,
        activeSlotCount: slots.length,
        discountPaise: discountPaise,
        commissionBasisPoints: kitty.commissionBasisPoints ?? 0,
        dividendBasis: basis,
        recipientIds: recipients,
      );
      final disposition = dispositionOverride ?? _dividendDisposition(kitty);
      final nextCycle = disposition == DividendDisposition.nextInstallment
          ? await _nextCycle(cycle)
          : null;
      if (disposition == DividendDisposition.nextInstallment &&
          nextCycle == null) {
        throw StateError(
          'There is no next installment to credit. Choose separate distribution.',
        );
      }
      final credits = nextCycle == null
          ? const <_DividendCredit>[]
          : await _allocateCredits(
              basis: basis,
              dividends: calculation.dividendsPaise,
              holders: holders,
              nextCycle: nextCycle,
            );

      await (_database.update(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).write(
        KittyCyclesCompanion(
          bidDiscountPaise: Value(discountPaise),
          commissionPaise: Value(calculation.commissionPaise),
          payoutPaise: Value(calculation.payoutPaise),
        ),
      );
      if (disposition == DividendDisposition.separateDistribution) {
        for (final entry in calculation.dividendsPaise.entries) {
          if (entry.value == 0) continue;
          await _insertDividend(
            cycleId: cycleId,
            recipientType: basis == DividendBasis.members ? 'member' : 'slot',
            recipientId: entry.key,
            amountPaise: entry.value,
            disposition: disposition,
          );
        }
      } else {
        for (final credit in credits) {
          if (credit.amountPaise == 0) continue;
          await (_database.update(
            _database.installmentDues,
          )..where((due) => due.id.equals(credit.due.id))).write(
            InstallmentDuesCompanion(
              dividendCreditPaise: Value(
                credit.due.dividendCreditPaise + credit.amountPaise,
              ),
            ),
          );
          await _insertDividend(
            cycleId: cycleId,
            recipientType: basis == DividendBasis.members ? 'member' : 'slot',
            recipientId: credit.recipientId,
            amountPaise: credit.amountPaise,
            disposition: disposition,
            dueId: credit.due.id,
          );
        }
      }
      await _writeAudit(
        cycleId: cycleId,
        before: {
          'bidDiscountPaise': cycle.bidDiscountPaise,
          'commissionPaise': cycle.commissionPaise,
          'payoutPaise': cycle.payoutPaise,
        },
        after: {
          'bidDiscountPaise': discountPaise,
          'commissionPaise': calculation.commissionPaise,
          'payoutPaise': calculation.payoutPaise,
          'dividendsPaise': calculation.dividendsPaise,
          'disposition': disposition.name,
        },
      );
      return AuctionSettlement(
        cycleId: cycle.id,
        cycleNumber: cycle.cycleNumber,
        calculation: calculation,
        disposition: disposition,
      );
    });
  }

  Future<FinancialCorrectionPreview> previewSettlementCorrection({
    required String cycleId,
  }) async {
    final cycle = await (_database.select(
      _database.kittyCycles,
    )..where((row) => row.id.equals(cycleId))).getSingleOrNull();
    if (cycle == null) throw ArgumentError('Auction cycle not found.');
    if (cycle.bidDiscountPaise == null) {
      throw StateError('This auction cycle has not been settled.');
    }
    final payout = await (_database.select(
      _database.payouts,
    )..where((row) => row.cycleId.equals(cycleId))).getSingleOrNull();
    final preview = FinancialCorrectionPreview(
      original: {
        'bidDiscountPaise': cycle.bidDiscountPaise,
        'commissionPaise': cycle.commissionPaise,
        'payoutPaise': cycle.payoutPaise,
      },
      corrected: const {},
      affectedEntities: ['cycle:${cycle.id}', 'auction:${cycle.id}'],
    );
    if (payout != null) {
      return FinancialCorrectionPreview(
        original: preview.original,
        corrected: preview.corrected,
        affectedEntities: preview.affectedEntities,
        blockedReason: 'This auction has a disbursed payout. Correct or reverse the payout before changing the settlement.',
      );
    }
    return preview;
  }

  Future<AuctionSettlement> correctSettlement({
    required String cycleId,
    required int discountPaise,
    required String reason,
    DividendDisposition? dispositionOverride,
  }) {
    if (reason.trim().isEmpty) {
      throw ArgumentError('Enter a reason for the correction.');
    }
    return _database.transaction(() async {
      final preview = await previewSettlementCorrection(cycleId: cycleId);
      if (preview.isBlocked) {
        throw StateError(
          preview.blockedReason ?? 'This correction is blocked.',
        );
      }
      final cycle = await (_database.select(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).getSingleOrNull();
      if (cycle == null) throw ArgumentError('Auction cycle not found.');
      final kitty = await _auctionKitty(cycle.kittyId);
      final payout = await (_database.select(
        _database.payouts,
      )..where((row) => row.cycleId.equals(cycleId))).getSingleOrNull();
      if (payout != null) {
        throw StateError(
          'This auction cannot be corrected after payout disbursement.',
        );
      }
      final slots =
          await (_database.select(_database.kittySlots)..where(
                (slot) => Expression.and([
                  slot.kittyId.equals(kitty.id),
                  slot.isActive.equals(true),
                ]),
              ))
              .get();
      if (slots.isEmpty) {
        throw StateError('Enroll at least one active slot before correction.');
      }
      final slotIds = slots.map((slot) => slot.id).toSet();
      final holders = await (_database.select(
        _database.slotHolders,
      )..where((holder) => holder.slotId.isIn(slotIds.toList()))).get();
      final basis = _dividendBasis(kitty);
      final recipientIds = basis == DividendBasis.members
          ? holders.map((holder) => holder.memberId).toSet().toList()
          : slots.map((slot) => slot.id).toList();
      final calculation = calculateAuctionSettlement(
        installmentPaise: kitty.installmentPaise,
        activeSlotCount: slots.length,
        discountPaise: discountPaise,
        commissionBasisPoints: kitty.commissionBasisPoints ?? 0,
        dividendBasis: basis,
        recipientIds: recipientIds,
      );
      final disposition =
          dispositionOverride ?? await _settledDisposition(cycleId);

      final oldEntries = await (_database.select(
        _database.dividendEntries,
      )..where((row) => row.cycleId.equals(cycleId))).get();
      for (final entry in oldEntries) {
        final dueId = entry.dueId;
        if (dueId != null) {
          final due = await (_database.select(
            _database.installmentDues,
          )..where((row) => row.id.equals(dueId))).getSingleOrNull();
          if (due != null) {
            final restored = due.dividendCreditPaise - entry.amountPaise;
            await (_database.update(
              _database.installmentDues,
            )..where((row) => row.id.equals(due.id))).write(
              InstallmentDuesCompanion(
                dividendCreditPaise: Value(restored < 0 ? 0 : restored),
              ),
            );
          }
        }
      }
      await (_database.delete(
        _database.dividendEntries,
      )..where((row) => row.cycleId.equals(cycleId))).go();

      final nextCycle = disposition == DividendDisposition.nextInstallment
          ? await _nextCycle(cycle)
          : null;
      if (disposition == DividendDisposition.nextInstallment &&
          nextCycle == null) {
        throw StateError(
          'There is no next installment to credit. Choose separate distribution.',
        );
      }
      final credits = nextCycle == null
          ? const <_DividendCredit>[]
          : await _allocateCredits(
              basis: basis,
              dividends: calculation.dividendsPaise,
              holders: holders,
              nextCycle: nextCycle,
            );

      await (_database.update(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).write(
        KittyCyclesCompanion(
          bidDiscountPaise: Value(discountPaise),
          commissionPaise: Value(calculation.commissionPaise),
          payoutPaise: Value(calculation.payoutPaise),
        ),
      );
      if (disposition == DividendDisposition.separateDistribution) {
        for (final entry in calculation.dividendsPaise.entries) {
          if (entry.value == 0) continue;
          await _insertDividend(
            cycleId: cycleId,
            recipientType: basis == DividendBasis.members ? 'member' : 'slot',
            recipientId: entry.key,
            amountPaise: entry.value,
            disposition: disposition,
          );
        }
      } else {
        for (final credit in credits) {
          if (credit.amountPaise == 0) continue;
          await (_database.update(
            _database.installmentDues,
          )..where((due) => due.id.equals(credit.due.id))).write(
            InstallmentDuesCompanion(
              dividendCreditPaise: Value(
                credit.due.dividendCreditPaise + credit.amountPaise,
              ),
            ),
          );
          await _insertDividend(
            cycleId: cycleId,
            recipientType: basis == DividendBasis.members ? 'member' : 'slot',
            recipientId: credit.recipientId,
            amountPaise: credit.amountPaise,
            disposition: disposition,
            dueId: credit.due.id,
          );
        }
      }
      await _writeAudit(
        cycleId: cycleId,
        action: 'auction_settlement_corrected',
        before: preview.original,
        after: {
          'bidDiscountPaise': discountPaise,
          'commissionPaise': calculation.commissionPaise,
          'payoutPaise': calculation.payoutPaise,
          'dividendsPaise': calculation.dividendsPaise,
          'disposition': disposition.name,
          'reason': reason,
        },
      );
      return AuctionSettlement(
        cycleId: cycle.id,
        cycleNumber: cycle.cycleNumber,
        calculation: calculation,
        disposition: disposition,
      );
    });
  }

  Future<List<_DividendCredit>> _allocateCredits({
    required DividendBasis basis,
    required Map<String, int> dividends,
    required List<SlotHolder> holders,
    required KittyCycle nextCycle,
  }) async {
    final query =
        _database.select(_database.installmentDues).join([
          innerJoin(
            _database.slotHolders,
            _database.slotHolders.id.equalsExp(
              _database.installmentDues.slotHolderId,
            ),
          ),
          innerJoin(
            _database.kittySlots,
            _database.kittySlots.id.equalsExp(_database.slotHolders.slotId),
          ),
        ])..where(
          Expression.and([
            _database.installmentDues.cycleId.equals(nextCycle.id),
            _database.kittySlots.isActive.equals(true),
          ]),
        );
    final dues = (await query.get())
        .map(
          (row) => _DueHolder(
            due: row.readTable(_database.installmentDues),
            holder: row.readTable(_database.slotHolders),
          ),
        )
        .toList(growable: false);
    final dueIds = dues.map((row) => row.due.id).toList(growable: false);
    final payments = dueIds.isEmpty
        ? <Payment>[]
        : await (_database.select(
            _database.payments,
          )..where((payment) => payment.dueId.isIn(dueIds))).get();
    final paidByDue = <String, int>{};
    for (final payment in payments) {
      paidByDue.update(
        payment.dueId,
        (total) => total + payment.amountPaise,
        ifAbsent: () => payment.amountPaise,
      );
    }

    final credits = <_DividendCredit>[];
    if (basis == DividendBasis.members) {
      for (final entry in dividends.entries) {
        final memberDues =
            dues.where((row) => row.holder.memberId == entry.key).toList()
              ..sort((left, right) => left.due.id.compareTo(right.due.id));
        _allocateAcrossDues(
          amountPaise: entry.value,
          recipientId: entry.key,
          dueRows: memberDues,
          paidByDue: paidByDue,
          credits: credits,
        );
      }
    } else {
      for (final entry in dividends.entries) {
        final slotHolders =
            holders.where((holder) => holder.slotId == entry.key).toList()
              ..sort((left, right) => left.memberId.compareTo(right.memberId));
        var allocatedPaise = 0;
        for (var index = 0; index < slotHolders.length; index++) {
          final holder = slotHolders[index];
          final holderAmount = index == slotHolders.length - 1
              ? entry.value - allocatedPaise
              : entry.value * holder.shareBasisPoints ~/ 10000;
          allocatedPaise += holderAmount;
          final dueRow = dues.firstWhere(
            (row) => row.holder.id == holder.id,
            orElse: () => throw StateError(
              'No next-cycle due exists for slot holder ${holder.id}.',
            ),
          );
          _addCredit(
            amountPaise: holderAmount,
            recipientId: entry.key,
            dueRow: dueRow,
            paidPaise: paidByDue[dueRow.due.id] ?? 0,
            credits: credits,
          );
        }
      }
    }
    return credits;
  }

  void _allocateAcrossDues({
    required int amountPaise,
    required String recipientId,
    required List<_DueHolder> dueRows,
    required Map<String, int> paidByDue,
    required List<_DividendCredit> credits,
  }) {
    if (amountPaise == 0) return;
    if (dueRows.isEmpty) {
      throw StateError(
        'No next-cycle due exists for dividend recipient $recipientId.',
      );
    }
    final capacities = <_DueHolder, int>{};
    for (final row in dueRows) {
      final capacity =
          row.due.amountPaise -
          row.due.dividendCreditPaise -
          (paidByDue[row.due.id] ?? 0);
      if (capacity > 0) capacities[row] = capacity;
    }
    final totalCapacity = capacities.values.fold<int>(
      0,
      (total, capacity) => total + capacity,
    );
    if (amountPaise > totalCapacity) {
      throw StateError(
        'The next installment cannot absorb the full member dividend. '
        'Choose separate distribution instead.',
      );
    }
    var remainingAmount = amountPaise;
    final activeRows = capacities.keys.toList(growable: false);
    for (var index = 0; index < activeRows.length; index++) {
      final row = activeRows[index];
      final capacity = capacities[row]!;
      final share = index == activeRows.length - 1
          ? remainingAmount
          : amountPaise * capacity ~/ totalCapacity;
      final allocation = share > capacity ? capacity : share;
      remainingAmount -= allocation;
      _addCredit(
        amountPaise: allocation,
        recipientId: recipientId,
        dueRow: row,
        paidPaise: paidByDue[row.due.id] ?? 0,
        credits: credits,
      );
    }
    if (remainingAmount > 0) {
      for (final row in activeRows) {
        final alreadyAllocated = credits
            .where((credit) => credit.due.id == row.due.id)
            .fold<int>(0, (total, credit) => total + credit.amountPaise);
        final capacity = capacities[row]! - alreadyAllocated;
        if (capacity <= 0) continue;
        final additional = remainingAmount < capacity
            ? remainingAmount
            : capacity;
        _addCredit(
          amountPaise: additional,
          recipientId: recipientId,
          dueRow: row,
          paidPaise: paidByDue[row.due.id] ?? 0,
          credits: credits,
        );
        remainingAmount -= additional;
        if (remainingAmount == 0) break;
      }
    }
    if (remainingAmount != 0) {
      throw StateError('Dividend credit allocation did not reconcile.');
    }
  }

  void _addCredit({
    required int amountPaise,
    required String recipientId,
    required _DueHolder dueRow,
    required int paidPaise,
    required List<_DividendCredit> credits,
  }) {
    if (amountPaise == 0) return;
    final existingCredit =
        dueRow.due.dividendCreditPaise +
        credits
            .where((credit) => credit.due.id == dueRow.due.id)
            .fold<int>(0, (total, credit) => total + credit.amountPaise);
    if (amountPaise + existingCredit + paidPaise > dueRow.due.amountPaise) {
      throw StateError(
        'The next installment cannot absorb the full dividend. '
        'Choose separate distribution instead.',
      );
    }
    credits.add(
      _DividendCredit(
        due: dueRow.due,
        recipientId: recipientId,
        amountPaise: amountPaise,
      ),
    );
  }

  Future<void> _insertDividend({
    required String cycleId,
    required String recipientType,
    required String recipientId,
    required int amountPaise,
    required DividendDisposition disposition,
    String? dueId,
  }) async {
    await _database
        .into(_database.dividendEntries)
        .insert(
          DividendEntriesCompanion.insert(
            id: generateId(),
            cycleId: cycleId,
            recipientType: recipientType,
            recipientId: recipientId,
            amountPaise: amountPaise,
            disposition: disposition.name,
            dueId: Value(dueId),
          ),
        );
  }

  Future<KittyCycle?> _nextCycle(KittyCycle cycle) {
    return (_database.select(_database.kittyCycles)
          ..where(
            (row) => Expression.and([
              row.kittyId.equals(cycle.kittyId),
              row.cycleNumber.isBiggerThanValue(cycle.cycleNumber),
            ]),
          )
          ..orderBy([(row) => OrderingTerm.asc(row.cycleNumber)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<Kitty> _auctionKitty(String kittyId) async {
    final kitty = await (_database.select(
      _database.kitties,
    )..where((row) => row.id.equals(kittyId))).getSingleOrNull();
    if (kitty == null) throw ArgumentError('Auction kitty not found.');
    if (kitty.mode != KittyMode.auction.name) {
      throw ArgumentError(
        'Auction settlement is only available for auction kitties.',
      );
    }
    return kitty;
  }

  DividendBasis _dividendBasis(Kitty kitty) {
    return switch (kitty.dividendBasis) {
      'members' => DividendBasis.members,
      'slots' => DividendBasis.slots,
      _ => throw StateError('Auction kitty has no valid dividend basis.'),
    };
  }

  DividendDisposition _dividendDisposition(Kitty kitty) {
    return _parseDisposition(kitty.dividendDisposition);
  }

  DividendDisposition _parseDisposition(String? disposition) {
    return switch (disposition) {
      'nextInstallment' => DividendDisposition.nextInstallment,
      'separateDistribution' => DividendDisposition.separateDistribution,
      _ => throw StateError('Auction kitty has no valid dividend disposition.'),
    };
  }

  Future<DividendDisposition> _settledDisposition(String cycleId) async {
    final audit =
        await (_database.select(_database.auditEntries)
              ..where(
                (entry) => Expression.and([
                  entry.entityType.equals('auction'),
                  entry.entityId.equals(cycleId),
                  entry.action.equals('auction_settled'),
                ]),
              )
              ..orderBy([(entry) => OrderingTerm.desc(entry.createdAt)])
              ..limit(1))
            .getSingleOrNull();
    if (audit == null) {
      throw StateError('Auction settlement audit record is missing.');
    }
    final payload = jsonDecode(audit.payloadJson) as Map<String, dynamic>;
    final after = payload['after'] as Map<String, dynamic>;
    return _parseDisposition(after['disposition'] as String?);
  }

  AuctionCalculation _calculationFor(
    Kitty kitty,
    KittyCycle cycle,
    int activeSlotCount,
    List<String> recipientIds,
  ) {
    final basis = _dividendBasis(kitty);
    return calculateAuctionSettlement(
      installmentPaise: kitty.installmentPaise,
      activeSlotCount: activeSlotCount,
      discountPaise: cycle.bidDiscountPaise!,
      commissionBasisPoints: kitty.commissionBasisPoints ?? 0,
      dividendBasis: basis,
      recipientIds: recipientIds,
    );
  }

  Future<void> _writeAudit({
    required String cycleId,
    required Map<String, Object?> before,
    required Map<String, Object?> after,
    String action = 'auction_settled',
  }) {
    return _database
        .into(_database.auditEntries)
        .insert(
          AuditEntriesCompanion.insert(
            id: generateId(),
            entityType: 'auction',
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

class _DueHolder {
  const _DueHolder({required this.due, required this.holder});

  final InstallmentDue due;
  final SlotHolder holder;
}

class _DividendCredit {
  const _DividendCredit({
    required this.due,
    required this.recipientId,
    required this.amountPaise,
  });

  final InstallmentDue due;
  final String recipientId;
  final int amountPaise;
}
