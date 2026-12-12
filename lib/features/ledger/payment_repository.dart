import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';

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

  Future<List<LedgerDueRow>> getDues({String? kittyId, DateTime? asOf}) async {
    final today = asOf ?? DateTime.now();
    await _refreshPenalties(today);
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
    if (kittyId != null) {
      query.where(_database.kitties.id.equals(kittyId));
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
    for (final payment in payments) {
      paidByDue.update(
        payment.dueId,
        (total) => total + payment.amountPaise,
        ifAbsent: () => payment.amountPaise,
      );
    }

    return joinedRows
        .map((row) {
          final due = row.readTable(_database.installmentDues);
          final cycle = row.readTable(_database.kittyCycles);
          final kitty = row.readTable(_database.kitties);
          final slot = row.readTable(_database.kittySlots);
          final member = row.readTable(_database.members);
          final paidPaise = paidByDue[due.id] ?? 0;
          return LedgerDueRow(
            due: due,
            kittyId: kitty.id,
            kittyName: kitty.name,
            cycleNumber: cycle.cycleNumber,
            dueDate: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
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

  Future<void> _refreshPenalties(DateTime asOf) async {
    await _database.transaction(() async {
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
      if (joinedRows.isEmpty) return;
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

      for (final row in joinedRows) {
        final due = row.readTable(_database.installmentDues);
        final cycle = row.readTable(_database.kittyCycles);
        final kitty = row.readTable(_database.kitties);
        if (!_isOverdue(
          dueDate: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
          graceDays: kitty.graceDays,
          asOf: asOf,
        )) {
          continue;
        }
        if (due.penaltyPaise > 0) continue;

        final paymentsOnTime = (paymentsByDue[due.id] ?? const <Payment>[])
            .where(
              (payment) => _wasPaidByGraceDeadline(
                paidAt: DateTime.fromMillisecondsSinceEpoch(payment.paidAt),
                dueDate: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
                graceDays: kitty.graceDays,
              ),
            )
            .fold<int>(0, (total, payment) => total + payment.amountPaise);
        final wasPaidOnTime = paymentsOnTime >= due.amountPaise;

        final penaltyPaise = wasPaidOnTime
            ? 0
            : switch (kitty.lateFeeKind) {
                null => 0,
                'fixed' => kitty.lateFeePaise!,
                'percentage' =>
                  due.amountPaise * kitty.lateFeeBasisPoints! ~/ 10000,
                _ => throw StateError(
                  'Unsupported late fee rule: ${kitty.lateFeeKind}',
                ),
              };
        if (due.penaltyPaise != penaltyPaise) {
          await (_database.update(
            _database.installmentDues,
          )..where((item) => item.id.equals(due.id))).write(
            InstallmentDuesCompanion(penaltyPaise: Value(penaltyPaise)),
          );
        }
      }
    });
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
