import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';
import '../corrections/financial_correction.dart';

enum PaymentMode {
  cash('Cash'),
  upi('UPI'),
  bankTransfer('Bank transfer'),
  cheque('Cheque');

  const PaymentMode(this.label);

  final String label;
}

enum DueStatus {
  paid('Paid'),
  pending('Pending'),
  overdue('Overdue'),
  partial('Partial');

  const DueStatus(this.label);

  final String label;
}

class LedgerDueRow {
  const LedgerDueRow({
    required this.due,
    required this.kittyId,
    required this.kittyName,
    required this.cycleNumber,
    required this.dueDate,
    required this.memberId,
    required this.slotNumber,
    required this.memberName,
    required this.amountPaidPaise,
    required this.status,
  });

  final InstallmentDue due;
  final String kittyId;
  final String kittyName;
  final int cycleNumber;
  final DateTime dueDate;
  final String memberId;
  final int slotNumber;
  final String memberName;
  final int amountPaidPaise;
  final DueStatus status;

  int get installmentAfterCreditPaise =>
      due.amountPaise - due.dividendCreditPaise;

  int get outstandingPaise => installmentAfterCreditPaise - amountPaidPaise;
}

class PaymentRepository {
  PaymentRepository(this._database);

  final AppDatabase _database;

  Future<List<Payment>> getPaymentsForDue(String dueId) {
    return (_database.select(_database.payments)
          ..where((payment) => payment.dueId.equals(dueId))
          ..orderBy([(payment) => OrderingTerm.asc(payment.paidAt)]))
        .get();
  }

  Future<List<LedgerDueRow>> getDues({
    String? kittyId,
    String? memberId,
    DateTime? asOf,
    bool refreshPenalties = true,
  }) async {
    final today = asOf ?? DateTime.now();
    final penaltiesByDue = refreshPenalties
        ? await _refreshPenalties(today)
        : null;
    final query = _database.select(_database.installmentDues).join([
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
      innerJoin(
        _database.members,
        _database.members.id.equalsExp(_database.slotHolders.memberId),
      ),
      innerJoin(
        _database.kittyCycles,
        _database.kittyCycles.id.equalsExp(_database.installmentDues.cycleId),
      ),
      innerJoin(
        _database.kitties,
        _database.kitties.id.equalsExp(_database.kittyCycles.kittyId),
      ),
    ]);
    final filters = <Expression<bool>>[];
    if (kittyId != null) {
      filters.add(_database.kitties.id.equals(kittyId));
    }
    if (memberId != null) {
      filters.add(_database.members.id.equals(memberId));
    }
    if (filters.isNotEmpty) {
      query.where(Expression.and(filters));
    }
    query.orderBy([
      OrderingTerm.asc(_database.kittyCycles.dueAt),
      OrderingTerm.asc(_database.kitties.name),
      OrderingTerm.asc(_database.kittySlots.slotNumber),
      OrderingTerm.asc(_database.members.name),
    ]);

    final joinedRows = await query.get();
    if (joinedRows.isEmpty) return const [];

    final dues = joinedRows
        .map((row) => row.readTable(_database.installmentDues))
        .toList(growable: false);
    final dueIds = dues.map((due) => due.id).toList(growable: false);
    final payments = await (_database.select(
      _database.payments,
    )..where((payment) => payment.dueId.isIn(dueIds))).get();
    final paidByDue = <String, int>{};
    final paymentsByDue = <String, List<Payment>>{};
    for (final payment in payments) {
      paidByDue.update(
        payment.dueId,
        (total) => total + payment.amountPaise,
        ifAbsent: () => payment.amountPaise,
      );
      paymentsByDue.putIfAbsent(payment.dueId, () => []).add(payment);
    }

    return joinedRows
        .map((row) {
          final due = row.readTable(_database.installmentDues);
          final cycle = row.readTable(_database.kittyCycles);
          final kitty = row.readTable(_database.kitties);
          final slot = row.readTable(_database.kittySlots);
          final member = row.readTable(_database.members);
          final dueWithPenalty = due.copyWith(
            penaltyPaise:
                penaltiesByDue?[due.id] ??
                _calculatePenalty(
                  due: due,
                  cycle: cycle,
                  kitty: kitty,
                  payments: paymentsByDue[due.id] ?? const [],
                  asOf: today,
                ),
          );
          final paidPaise = paidByDue[due.id] ?? 0;
          return LedgerDueRow(
            due: dueWithPenalty,
            kittyId: kitty.id,
            kittyName: kitty.name,
            cycleNumber: cycle.cycleNumber,
            dueDate: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
            memberId: member.id,
            slotNumber: slot.slotNumber,
            memberName: member.name,
            amountPaidPaise: paidPaise,
            status: _dueStatus(
              amountPaise: due.amountPaise - due.dividendCreditPaise,
              amountPaidPaise: paidPaise,
              dueDate: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
              graceDays: kitty.graceDays,
              asOf: today,
            ),
          );
        })
        .toList(growable: false);
  }

  Future<Map<String, int>> _refreshPenalties(DateTime asOf) {
    return _database.transaction(() async {
      final penaltiesByDue = await _calculatePenalties(asOf);
      final dues = await _database.select(_database.installmentDues).get();
      for (final due in dues) {
        final penaltyPaise = penaltiesByDue[due.id];
        if (penaltyPaise != null && penaltyPaise != due.penaltyPaise) {
          await (_database.update(
            _database.installmentDues,
          )..where((item) => item.id.equals(due.id))).write(
            InstallmentDuesCompanion(penaltyPaise: Value(penaltyPaise)),
          );
        }
      }
      return penaltiesByDue;
    });
  }

  Future<Map<String, int>> _calculatePenalties(DateTime asOf) async {
    final query = _database.select(_database.installmentDues).join([
      innerJoin(
        _database.kittyCycles,
        _database.kittyCycles.id.equalsExp(_database.installmentDues.cycleId),
      ),
      innerJoin(
        _database.kitties,
        _database.kitties.id.equalsExp(_database.kittyCycles.kittyId),
      ),
    ]);
    final joinedRows = await query.get();
    if (joinedRows.isEmpty) return const {};
    final dueIds = joinedRows
        .map((row) => row.readTable(_database.installmentDues).id)
        .toList(growable: false);
    final payments = await (_database.select(
      _database.payments,
    )..where((payment) => payment.dueId.isIn(dueIds))).get();
    final paymentsByDue = <String, List<Payment>>{};
    for (final payment in payments) {
      paymentsByDue.putIfAbsent(payment.dueId, () => []).add(payment);
    }

    final penaltiesByDue = <String, int>{};
    for (final row in joinedRows) {
      final due = row.readTable(_database.installmentDues);
      final cycle = row.readTable(_database.kittyCycles);
      final kitty = row.readTable(_database.kitties);
      penaltiesByDue[due.id] = _calculatePenalty(
        due: due,
        cycle: cycle,
        kitty: kitty,
        payments: paymentsByDue[due.id] ?? const [],
        asOf: asOf,
      );
    }
    return penaltiesByDue;
  }

  int _calculatePenalty({
    required InstallmentDue due,
    required KittyCycle cycle,
    required Kitty kitty,
    required List<Payment> payments,
    required DateTime asOf,
  }) {
    if (due.penaltyPaise > 0 ||
        !_isOverdue(
          dueDate: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
          graceDays: kitty.graceDays,
          asOf: asOf,
        )) {
      return due.penaltyPaise;
    }

    final paymentsOnTime = payments
        .where(
          (payment) => _wasPaidByGraceDeadline(
            paidAt: DateTime.fromMillisecondsSinceEpoch(payment.paidAt),
            dueDate: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
            graceDays: kitty.graceDays,
          ),
        )
        .fold<int>(0, (total, payment) => total + payment.amountPaise);
    if (paymentsOnTime >= due.amountPaise) return 0;

    return switch (kitty.lateFeeKind) {
      null => 0,
      'fixed' => kitty.lateFeePaise!,
      'percentage' => due.amountPaise * kitty.lateFeeBasisPoints! ~/ 10000,
      _ => throw StateError('Unsupported late fee rule: ${kitty.lateFeeKind}'),
    };
  }

  Future<String> recordPayment({
    required String dueId,
    required int amountPaise,
    required DateTime paidAt,
    required PaymentMode mode,
    String? reference,
    String? notes,
  }) async {
    if (amountPaise <= 0) {
      throw ArgumentError.value(
        amountPaise,
        'amountPaise',
        'Must be positive.',
      );
    }

    return _database.transaction(() async {
      final due = await (_database.select(
        _database.installmentDues,
      )..where((row) => row.id.equals(dueId))).getSingleOrNull();
      if (due == null) {
        throw ArgumentError.value(dueId, 'dueId', 'Installment due not found.');
      }

      final existingPayments = await (_database.select(
        _database.payments,
      )..where((payment) => payment.dueId.equals(dueId))).get();
      final paidPaise = existingPayments.fold<int>(
        0,
        (total, payment) => total + payment.amountPaise,
      );
      final outstandingPaise =
          due.amountPaise - due.dividendCreditPaise - paidPaise;
      if (amountPaise > outstandingPaise) {
        throw ArgumentError.value(
          amountPaise,
          'amountPaise',
          'Payment exceeds the outstanding installment balance.',
        );
      }

      final paymentId = generateId();
      await _database
          .into(_database.payments)
          .insert(
            PaymentsCompanion.insert(
              id: paymentId,
              dueId: dueId,
              amountPaise: amountPaise,
              paidAt: paidAt.toUtc().millisecondsSinceEpoch,
              paymentMode: mode.name,
              reference: Value(_optionalText(reference)),
              notes: Value(_optionalText(notes)),
            ),
          );
      return paymentId;
    });
  }

  FinancialCorrectionPreview previewPaymentCorrection({
    required Payment payment,
    required int newAmountPaise,
    required DateTime newPaidAt,
    required PaymentMode newMode,
    String? newReference,
    String? newNotes,
  }) {
    final affected = <String>['payment:${payment.id}', 'due:${payment.dueId}'];
    return FinancialCorrectionPreview(
      original: {
        'amountPaise': payment.amountPaise,
        'paidAt': DateTime.fromMillisecondsSinceEpoch(
          payment.paidAt,
          isUtc: true,
        ).toIso8601String(),
        'paymentMode': payment.paymentMode,
        'reference': payment.reference,
        'notes': payment.notes,
      },
      corrected: {
        'amountPaise': newAmountPaise,
        'paidAt': newPaidAt.toUtc().toIso8601String(),
        'paymentMode': newMode.name,
        'reference': _optionalText(newReference),
        'notes': _optionalText(newNotes),
      },
      affectedEntities: affected,
    );
  }

  Future<void> correctPayment({
    required String paymentId,
    required int amountPaise,
    required DateTime paidAt,
    required PaymentMode mode,
    required String reason,
    String? reference,
    String? notes,
  }) async {
    if (reason.trim().isEmpty) {
      throw ArgumentError('Enter a reason for the correction.');
    }
    if (amountPaise <= 0) {
      throw ArgumentError('Payment amount must be greater than zero.');
    }

    await _database.transaction(() async {
      final payment = await (_database.select(
        _database.payments,
      )..where((row) => row.id.equals(paymentId))).getSingleOrNull();
      if (payment == null) {
        throw ArgumentError('Payment not found.');
      }
      final due = await (_database.select(
        _database.installmentDues,
      )..where((row) => row.id.equals(payment.dueId))).getSingleOrNull();
      if (due == null) {
        throw StateError('The payment due no longer exists.');
      }
      final otherPayments =
          await (_database.select(_database.payments)..where(
                (row) => Expression.and([
                  row.dueId.equals(payment.dueId),
                  row.id.equals(payment.id).not(),
                ]),
              ))
              .get();
      final otherPaid = otherPayments.fold<int>(
        0,
        (total, row) => total + row.amountPaise,
      );
      final netDue = due.amountPaise - due.dividendCreditPaise;
      if (otherPaid + amountPaise > netDue) {
        throw ArgumentError(
          'The corrected payment would exceed the due balance.',
        );
      }

      final preview = previewPaymentCorrection(
        payment: payment,
        newAmountPaise: amountPaise,
        newPaidAt: paidAt,
        newMode: mode,
        newReference: reference,
        newNotes: notes,
      );
      await (_database.update(
        _database.payments,
      )..where((row) => row.id.equals(paymentId))).write(
        PaymentsCompanion(
          amountPaise: Value(amountPaise),
          paidAt: Value(paidAt.toUtc().millisecondsSinceEpoch),
          paymentMode: Value(mode.name),
          reference: Value(_optionalText(reference)),
          notes: Value(_optionalText(notes)),
        ),
      );
      await _database
          .into(_database.auditEntries)
          .insert(
            AuditEntriesCompanion.insert(
              id: generateId(),
              entityType: 'payment',
              entityId: paymentId,
              action: 'payment_corrected',
              payloadJson: jsonEncode(preview.toAuditPayload(reason: reason)),
              createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
            ),
          );
    });
  }

  Future<void> reversePayment({
    required String paymentId,
    required String reason,
  }) async {
    if (reason.trim().isEmpty) {
      throw ArgumentError('Enter a reason for the reversal.');
    }
    await _database.transaction(() async {
      final payment = await (_database.select(
        _database.payments,
      )..where((row) => row.id.equals(paymentId))).getSingleOrNull();
      if (payment == null) {
        throw ArgumentError('Payment not found.');
      }
      await (_database.delete(
        _database.payments,
      )..where((row) => row.id.equals(paymentId))).go();
      await _database
          .into(_database.auditEntries)
          .insert(
            AuditEntriesCompanion.insert(
              id: generateId(),
              entityType: 'payment',
              entityId: paymentId,
              action: 'payment_reversed',
              payloadJson: jsonEncode({
                'reason': reason,
                'before': {
                  'paymentId': payment.id,
                  'dueId': payment.dueId,
                  'amountPaise': payment.amountPaise,
                  'paymentMode': payment.paymentMode,
                },
                'after': {'amountPaise': 0, 'status': 'reversed'},
                'affectedEntities': [
                  'payment:${payment.id}',
                  'due:${payment.dueId}',
                ],
                'recordedAt': DateTime.now().toUtc().toIso8601String(),
              }),
              createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
            ),
          );
    });
  }

  String? _optionalText(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

DueStatus _dueStatus({
  required int amountPaise,
  required int amountPaidPaise,
  required DateTime dueDate,
  required int graceDays,
  required DateTime asOf,
}) {
  final outstanding = amountPaise - amountPaidPaise;
  if (outstanding <= 0) return DueStatus.paid;
  if (_isOverdue(dueDate: dueDate, graceDays: graceDays, asOf: asOf)) {
    return DueStatus.overdue;
  }
  if (amountPaidPaise > 0) return DueStatus.partial;
  return DueStatus.pending;
}

bool _isOverdue({
  required DateTime dueDate,
  required int graceDays,
  required DateTime asOf,
}) {
  final dueDay = DateTime(dueDate.year, dueDate.month, dueDate.day);
  final today = DateTime(asOf.year, asOf.month, asOf.day);
  return today.isAfter(dueDay.add(Duration(days: graceDays)));
}

bool _wasPaidByGraceDeadline({
  required DateTime paidAt,
  required DateTime dueDate,
  required int graceDays,
}) {
  final paymentDay = paidAt.toLocal();
  final paymentDate = DateTime(
    paymentDay.year,
    paymentDay.month,
    paymentDay.day,
  );
  final dueDateOnly = DateTime(dueDate.year, dueDate.month, dueDate.day);
  final lastGraceDate = dueDateOnly.add(Duration(days: graceDays));
  return !paymentDate.isAfter(lastGraceDate);
}
