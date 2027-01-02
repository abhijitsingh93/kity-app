import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/cycle_schedule.dart';
import '../../core/domain/ids.dart';
import '../../core/domain/local_repository.dart';
import '../corrections/financial_correction.dart';
import 'kitty_model.dart';

class KittyRepository implements LocalRepository<KittyRecord> {
  KittyRepository(this._database);

  final AppDatabase _database;

  Future<void> deleteConfirmed(String kittyId) {
    return _database.transaction(() async {
      final row = await (_database.select(
        _database.kitties,
      )..where((kitty) => kitty.id.equals(kittyId))).getSingleOrNull();
      if (row == null) throw ArgumentError('Kitty not found.');
      final before = _kittyAuditSnapshot(row);
      await (_database.delete(
        _database.kitties,
      )..where((kitty) => kitty.id.equals(kittyId))).go();
      await _database
          .into(_database.auditEntries)
          .insert(
            AuditEntriesCompanion.insert(
              id: generateId(),
              entityType: 'kitty',
              entityId: kittyId,
              action: 'kitty_deleted',
              payloadJson: jsonEncode({
                'before': before,
                'after': null,
                'recordedAt': DateTime.now().toUtc().toIso8601String(),
              }),
              createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
            ),
          );
    });
  }

  @override
  Future<KittyRecord?> findById(String id) async {
    final row = await (_database.select(
      _database.kitties,
    )..where((kitty) => kitty.id.equals(id))).getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<List<KittyRecord>> getAll() async {
    final rows = await (_database.select(
      _database.kitties,
    )..orderBy([(kitty) => OrderingTerm.desc(kitty.createdAt)])).get();
    return rows.map(_fromRow).toList(growable: false);
  }

  Future<List<KittyCycle>> getCycles(String kittyId) {
    return (_database.select(_database.kittyCycles)
          ..where((cycle) => cycle.kittyId.equals(kittyId))
          ..orderBy([(cycle) => OrderingTerm.asc(cycle.cycleNumber)]))
        .get();
  }

  FinancialCorrectionPreview previewCycleDueCorrection({
    required KittyCycle cycle,
    required int amountPaise,
    required DateTime dueAt,
  }) {
    return FinancialCorrectionPreview(
      original: {
        'cycleNumber': cycle.cycleNumber,
        'dueAt': DateTime.fromMillisecondsSinceEpoch(
          cycle.dueAt,
          isUtc: true,
        ).toIso8601String(),
      },
      corrected: {
        'cycleNumber': cycle.cycleNumber,
        'dueAt': dueAt.toUtc().toIso8601String(),
        'amountPaise': amountPaise,
      },
      affectedEntities: ['cycle:${cycle.id}', 'kitty:${cycle.kittyId}'],
    );
  }

  Future<FinancialCorrectionPreview> previewCycleCorrection({
    required String cycleId,
    required int amountPaise,
    required DateTime dueAt,
  }) async {
    final cycle = await (_database.select(
      _database.kittyCycles,
    )..where((row) => row.id.equals(cycleId))).getSingleOrNull();
    if (cycle == null) throw ArgumentError('Cycle not found.');
    final payout = await (_database.select(
      _database.payouts,
    )..where((row) => row.cycleId.equals(cycleId))).getSingleOrNull();
    final preview = previewCycleDueCorrection(
      cycle: cycle,
      amountPaise: amountPaise,
      dueAt: dueAt,
    );
    if (payout != null) {
      return FinancialCorrectionPreview(
        original: preview.original,
        corrected: preview.corrected,
        affectedEntities: preview.affectedEntities,
        blockedReason: 'This cycle has a recorded payout. Correct or reverse the payout before changing the cycle.',
      );
    }
    return preview;
  }

  Future<void> correctCycle({
    required String cycleId,
    required int amountPaise,
    required DateTime dueAt,
    required String reason,
  }) async {
    if (reason.trim().isEmpty) {
      throw ArgumentError('Enter a reason for the correction.');
    }
    if (amountPaise <= 0) {
      throw ArgumentError('Cycle amount must be greater than zero.');
    }
    await _database.transaction(() async {
      final preview = await previewCycleCorrection(
        cycleId: cycleId,
        amountPaise: amountPaise,
        dueAt: dueAt,
      );
      if (preview.isBlocked) {
        throw StateError(
          preview.blockedReason ?? 'This correction is blocked.',
        );
      }
      await (_database.update(
        _database.kittyCycles,
      )..where((row) => row.id.equals(cycleId))).write(
        KittyCyclesCompanion(
          dueAt: Value(dueAt.toUtc().millisecondsSinceEpoch),
        ),
      );
      final dues = await (_database.select(
        _database.installmentDues,
      )..where((row) => row.cycleId.equals(cycleId))).get();
      for (final due in dues) {
        final payments = await (_database.select(
          _database.payments,
        )..where((payment) => payment.dueId.equals(due.id))).get();
        final paid = payments.fold<int>(
          0,
          (total, payment) => total + payment.amountPaise,
        );
        if (paid > amountPaise - due.dividendCreditPaise) {
          throw ArgumentError(
            'The cycle correction would create an invalid overpayment.',
          );
        }
        await (_database.update(_database.installmentDues)
              ..where((row) => row.id.equals(due.id)))
            .write(InstallmentDuesCompanion(amountPaise: Value(amountPaise)));
      }
      await _database
          .into(_database.auditEntries)
          .insert(
            AuditEntriesCompanion.insert(
              id: generateId(),
              entityType: 'cycle',
              entityId: cycleId,
              action: 'cycle_corrected',
              payloadJson: jsonEncode(preview.toAuditPayload(reason: reason)),
              createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
            ),
          );
    });
  }

  Future<void> correctFutureCycles({
    required String kittyId,
    required int fromCycleNumber,
    required int amountPaise,
    required String reason,
  }) async {
    if (reason.trim().isEmpty) {
      throw ArgumentError('Enter a reason for the correction.');
    }
    if (amountPaise <= 0) {
      throw ArgumentError('Cycle amount must be greater than zero.');
    }
    await _database.transaction(() async {
      final kitty = await (_database.select(
        _database.kitties,
      )..where((row) => row.id.equals(kittyId))).getSingleOrNull();
      if (kitty == null) throw ArgumentError('Kitty not found.');
      final cycles =
          await (_database.select(_database.kittyCycles)..where(
                (row) => Expression.and([
                  row.kittyId.equals(kittyId),
                  row.cycleNumber.isBiggerOrEqualValue(fromCycleNumber),
                ]),
              ))
              .get();
      if (cycles.isEmpty) {
        throw ArgumentError('No future cycles are available.');
      }
      final affected = <String>[];
      for (final cycle in cycles) {
        final payout = await (_database.select(
          _database.payouts,
        )..where((row) => row.cycleId.equals(cycle.id))).getSingleOrNull();
        if (payout != null) {
          throw StateError(
            'Future-cycle correction cannot include a cycle with a recorded payout.',
          );
        }
        final dues = await (_database.select(
          _database.installmentDues,
        )..where((row) => row.cycleId.equals(cycle.id))).get();
        for (final due in dues) {
          final paid = await (_database.select(
            _database.payments,
          )..where((row) => row.dueId.equals(due.id))).get();
          final paidPaise = paid.fold<int>(
            0,
            (total, payment) => total + payment.amountPaise,
          );
          if (paidPaise > amountPaise - due.dividendCreditPaise) {
            throw StateError(
              'A future cycle already has payments that conflict with the correction.',
            );
          }
          await (_database.update(_database.installmentDues)
                ..where((row) => row.id.equals(due.id)))
              .write(InstallmentDuesCompanion(amountPaise: Value(amountPaise)));
        }
        affected.add('cycle:${cycle.id}');
      }
      await (_database.update(_database.kitties)
            ..where((row) => row.id.equals(kittyId)))
          .write(KittiesCompanion(installmentPaise: Value(amountPaise)));
      await _database
          .into(_database.auditEntries)
          .insert(
            AuditEntriesCompanion.insert(
              id: generateId(),
              entityType: 'kitty',
              entityId: kittyId,
              action: 'future_cycles_corrected',
              payloadJson: jsonEncode({
                'reason': reason,
                'before': {'installmentPaise': kitty.installmentPaise},
                'after': {
                  'installmentPaise': amountPaise,
                  'fromCycleNumber': fromCycleNumber,
                },
                'affectedEntities': affected,
                'recordedAt': DateTime.now().toUtc().toIso8601String(),
              }),
              createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
            ),
          );
    });
  }

  @override
  Future<void> save(KittyRecord kitty) async {
    final validationError = kitty.validate();
    if (validationError != null) {
      throw ArgumentError(validationError);
    }

    await _database.transaction(() async {
      final existing = await (_database.select(
        _database.kitties,
      )..where((row) => row.id.equals(kitty.id))).getSingleOrNull();
      final cycleScheduleChanged =
          existing != null &&
          (existing.cycleCount != kitty.cycleCount ||
              existing.installmentPaise != kitty.installmentPaise ||
              existing.mode != kitty.mode.name ||
              existing.frequency != kitty.frequency.name ||
              existing.retailBonusKind != kitty.retailBonusKind?.name ||
              existing.retailBonusValue != kitty.retailBonusValue ||
              existing.firstDueAt !=
                  _dateOnly(kitty.firstDueDate).millisecondsSinceEpoch);
      final lateFeeTermsChanged =
          existing != null &&
          (existing.graceDays != kitty.graceDays ||
              existing.lateFeeKind != kitty.lateFeeKind ||
              existing.lateFeePaise != kitty.lateFeePaise ||
              existing.lateFeeBasisPoints != kitty.lateFeeBasisPoints);
      final auctionTermsChanged =
          existing != null &&
          (existing.commissionBasisPoints != kitty.commissionBasisPoints ||
              existing.dividendBasis != kitty.dividendBasis?.name ||
              existing.dividendDisposition != kitty.dividendDisposition?.name);
      final cycles = await (_database.select(
        _database.kittyCycles,
      )..where((cycle) => cycle.kittyId.equals(kitty.id))).get();
      if ((cycleScheduleChanged ||
              lateFeeTermsChanged ||
              auctionTermsChanged) &&
          await _scheduleHasFinancialActivity(cycles)) {
        throw StateError(
          'Kitty terms cannot be changed after dues or payouts are recorded.',
        );
      }

      await _database
          .into(_database.kitties)
          .insertOnConflictUpdate(
            KittiesCompanion.insert(
              id: kitty.id,
              name: kitty.name.trim(),
              mode: kitty.mode.name,
              installmentPaise: kitty.installmentPaise,
              cycleCount: kitty.cycleCount,
              frequency: kitty.frequency.name,
              firstDueAt: _dateOnly(kitty.firstDueDate).millisecondsSinceEpoch,
              commissionBasisPoints: Value(kitty.commissionBasisPoints),
              dividendBasis: Value(kitty.dividendBasis?.name),
              dividendDisposition: Value(kitty.dividendDisposition?.name),
              retailBonusKind: Value(kitty.retailBonusKind?.name),
              retailBonusValue: Value(kitty.retailBonusValue),
              redemptionMode: Value(kitty.redemptionMode?.name),
              graceDays: Value(kitty.graceDays),
              lateFeeKind: Value(kitty.lateFeeKind),
              lateFeePaise: Value(kitty.lateFeePaise),
              lateFeeBasisPoints: Value(kitty.lateFeeBasisPoints),
              status: Value(kitty.status),
              redeemedAt: Value(kitty.redeemedAt?.millisecondsSinceEpoch),
              createdAt: kitty.createdAt.millisecondsSinceEpoch,
            ),
          );
      if (existing == null || cycleScheduleChanged) {
        await _writeSchedule(kitty, cycles);
      }
    });
  }

  Future<void> markRedeemed(String kittyId, DateTime redeemedAt) async {
    final kitty = await findById(kittyId);
    if (kitty == null) {
      throw StateError('The selected kitty does not exist.');
    }
    if (kitty.mode != KittyMode.retailGold) {
      throw ArgumentError('Only Retail/Gold kitties can be marked redeemed.');
    }
    final cycles =
        await (_database.select(_database.kittyCycles)
              ..where((cycle) => cycle.kittyId.equals(kittyId))
              ..orderBy([(cycle) => OrderingTerm.desc(cycle.cycleNumber)]))
            .get();
    if (cycles.length != kitty.cycleCount ||
        cycles.isEmpty ||
        cycles.first.dueAt > redeemedAt.millisecondsSinceEpoch) {
      throw StateError('The Retail/Gold scheme has not completed its cycles.');
    }
    await (_database.update(
      _database.kitties,
    )..where((row) => row.id.equals(kittyId))).write(
      KittiesCompanion(
        status: const Value('redeemed'),
        redeemedAt: Value(redeemedAt.millisecondsSinceEpoch),
      ),
    );
  }

  KittyRecord _fromRow(Kitty row) {
    return KittyRecord(
      id: row.id,
      name: row.name,
      mode: KittyMode.values.byName(row.mode),
      installmentPaise: row.installmentPaise,
      cycleCount: row.cycleCount,
      frequency: CycleFrequency.values.byName(row.frequency),
      firstDueDate: DateTime.fromMillisecondsSinceEpoch(row.firstDueAt),
      graceDays: row.graceDays,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      status: row.status,
      redeemedAt: row.redeemedAt == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(row.redeemedAt!),
      commissionBasisPoints: row.commissionBasisPoints,
      dividendBasis: row.dividendBasis == null
          ? null
          : DividendBasis.values.byName(row.dividendBasis!),
      dividendDisposition: row.dividendDisposition == null
          ? null
          : DividendDisposition.values.byName(row.dividendDisposition!),
      retailBonusKind: row.retailBonusKind == null
          ? null
          : RetailBonusKind.values.byName(row.retailBonusKind!),
      retailBonusValue: row.retailBonusValue,
      redemptionMode: row.redemptionMode == null
          ? null
          : RedemptionMode.values.byName(row.redemptionMode!),
      lateFeeKind: row.lateFeeKind,
      lateFeePaise: row.lateFeePaise,
      lateFeeBasisPoints: row.lateFeeBasisPoints,
    );
  }

  Future<bool> _scheduleHasFinancialActivity(List<KittyCycle> cycles) async {
    if (cycles.isEmpty) return false;
    if (cycles.any(
      (cycle) =>
          cycle.winnerMemberId != null ||
          cycle.bidDiscountPaise != null ||
          cycle.payoutPaise != null,
    )) {
      return true;
    }
    final cycleIds = cycles.map((cycle) => cycle.id).toList(growable: false);
    final dues = await (_database.select(
      _database.installmentDues,
    )..where((due) => due.cycleId.isIn(cycleIds))).get();
    if (dues.isNotEmpty) return true;
    final payouts = await (_database.select(
      _database.payouts,
    )..where((payout) => payout.cycleId.isIn(cycleIds))).get();
    return payouts.isNotEmpty;
  }

  Future<void> _writeSchedule(
    KittyRecord kitty,
    List<KittyCycle> existingCycles,
  ) async {
    final dates = generateCycleDates(
      firstDueDate: kitty.firstDueDate,
      cycleCount: kitty.cycleCount,
      frequency: kitty.frequency,
    );
    final cyclesByNumber = {
      for (final cycle in existingCycles) cycle.cycleNumber: cycle,
    };
    final bonusPaise = calculateRetailBonusPaise(kitty);

    for (var index = 0; index < dates.length; index++) {
      final cycleNumber = index + 1;
      final existing = cyclesByNumber[cycleNumber];
      final isFreeInstallment =
          kitty.mode == KittyMode.retailGold &&
          kitty.retailBonusKind == RetailBonusKind.freeInstallment &&
          cycleNumber == kitty.cycleCount;
      final bonusForCycle = kitty.mode != KittyMode.retailGold
          ? 0
          : kitty.retailBonusKind == RetailBonusKind.freeInstallment
          ? (isFreeInstallment ? kitty.installmentPaise : 0)
          : cycleNumber == kitty.cycleCount
          ? bonusPaise
          : 0;
      if (existing == null) {
        await _database
            .into(_database.kittyCycles)
            .insert(
              KittyCyclesCompanion.insert(
                id: generateId(),
                kittyId: kitty.id,
                cycleNumber: cycleNumber,
                dueAt: dates[index].millisecondsSinceEpoch,
                isFreeInstallment: Value(isFreeInstallment),
                retailBonusPaise: Value(bonusForCycle),
              ),
            );
      } else {
        await (_database.update(
          _database.kittyCycles,
        )..where((cycle) => cycle.id.equals(existing.id))).write(
          KittyCyclesCompanion(
            dueAt: Value(dates[index].millisecondsSinceEpoch),
            isFreeInstallment: Value(isFreeInstallment),
            retailBonusPaise: Value(bonusForCycle),
          ),
        );
      }
    }

    final obsoleteCycleIds = existingCycles
        .where((cycle) => cycle.cycleNumber > kitty.cycleCount)
        .map((cycle) => cycle.id)
        .toList(growable: false);
    if (obsoleteCycleIds.isNotEmpty) {
      await (_database.delete(
        _database.kittyCycles,
      )..where((cycle) => cycle.id.isIn(obsoleteCycleIds))).go();
    }
  }

  Map<String, Object?> _kittyAuditSnapshot(Kitty row) {
    return {
      'id': row.id,
      'name': row.name,
      'mode': row.mode,
      'installmentPaise': row.installmentPaise,
      'cycleCount': row.cycleCount,
      'frequency': row.frequency,
      'status': row.status,
    };
  }

  DateTime _dateOnly(DateTime value) {
    if (value.isUtc) {
      return DateTime.utc(value.year, value.month, value.day);
    }
    return DateTime(value.year, value.month, value.day);
  }
}

int calculateRetailBonusPaise(KittyRecord kitty) {
  if (kitty.mode != KittyMode.retailGold) {
    return 0;
  }
  final value = kitty.retailBonusValue ?? 0;
  return switch (kitty.retailBonusKind) {
    RetailBonusKind.freeInstallment => kitty.installmentPaise,
    RetailBonusKind.bonusPercent =>
      (kitty.installmentPaise * kitty.cycleCount * value + 5000) ~/ 10000,
    RetailBonusKind.bonusAmount => value,
    null => 0,
  };
}
