import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../draws/payout_repository.dart';
import '../ledger/payment_repository.dart';

class FinancialReportPayment {
  const FinancialReportPayment({
    required this.date,
    required this.amountPaise,
    required this.mode,
    required this.reference,
  });

  final DateTime date;
  final int amountPaise;
  final String mode;
  final String? reference;
}

class FinancialReportDue {
  const FinancialReportDue({
    required this.kittyName,
    required this.cycleNumber,
    required this.slotNumber,
    required this.dueDate,
    required this.status,
    required this.memberName,
    required this.installmentPaise,
    required this.dividendCreditPaise,
    required this.penaltyPaise,
    required this.netPayablePaise,
    required this.paidPaise,
    required this.outstandingPaise,
    required this.overpaidPaise,
    required this.payments,
  });

  final String kittyName;
  final int cycleNumber;
  final int slotNumber;
  final DateTime dueDate;
  final String status;
  final String memberName;
  final int installmentPaise;
  final int dividendCreditPaise;
  final int penaltyPaise;
  final int netPayablePaise;
  final int paidPaise;
  final int outstandingPaise;
  final int overpaidPaise;
  final List<FinancialReportPayment> payments;
}

class FinancialReportPayout {
  const FinancialReportPayout({
    required this.kittyName,
    required this.cycleNumber,
    required this.slotNumber,
    required this.memberName,
    required this.date,
    required this.amountPaise,
    required this.mode,
  });

  final String kittyName;
  final int cycleNumber;
  final int slotNumber;
  final String memberName;
  final DateTime date;
  final int amountPaise;
  final String mode;
}

class FinancialReportTotals {
  const FinancialReportTotals({
    required this.netPayablePaise,
    required this.paidPaise,
    required this.outstandingPaise,
    required this.overpaidPaise,
    required this.payoutPaise,
  });

  final int netPayablePaise;
  final int paidPaise;
  final int outstandingPaise;
  final int overpaidPaise;
  final int payoutPaise;
}

class SelectedKittyMemberSummary {
  const SelectedKittyMemberSummary({
    required this.kittyName,
    required this.netPayablePaise,
    required this.paidPaise,
    required this.outstandingPaise,
    required this.overpaidPaise,
    required this.payoutPaise,
  });

  final String kittyName;
  final int netPayablePaise;
  final int paidPaise;
  final int outstandingPaise;
  final int overpaidPaise;
  final int payoutPaise;

  bool get hasActivity =>
      netPayablePaise != 0 ||
      paidPaise != 0 ||
      outstandingPaise != 0 ||
      overpaidPaise != 0 ||
      payoutPaise != 0;
}

class FinancialReport {
  const FinancialReport({
    required this.entityName,
    required this.generatedAt,
    required this.dues,
    required this.payouts,
  });

  final String entityName;
  final DateTime generatedAt;
  final List<FinancialReportDue> dues;
  final List<FinancialReportPayout> payouts;

  FinancialReportTotals get totals {
    final netPayable = dues.fold<int>(
      0,
      (total, due) => total + due.netPayablePaise,
    );
    final paid = dues.fold<int>(0, (total, due) => total + due.paidPaise);
    final outstanding = dues.fold<int>(
      0,
      (total, due) => total + due.outstandingPaise,
    );
    final overpaid = dues.fold<int>(
      0,
      (total, due) => total + due.overpaidPaise,
    );
    final payout = payouts.fold<int>(
      0,
      (total, payout) => total + payout.amountPaise,
    );
    return FinancialReportTotals(
      netPayablePaise: netPayable,
      paidPaise: paid,
      outstandingPaise: outstanding,
      overpaidPaise: overpaid,
      payoutPaise: payout,
    );
  }
}

class FinancialReportService {
  FinancialReportService(this.database);

  final AppDatabase database;

  Future<SelectedKittyMemberSummary> createMemberKittySummary({
    required String memberId,
    required String kittyId,
  }) async {
    final kitty = await (database.select(
      database.kitties,
    )..where((row) => row.id.equals(kittyId))).getSingle();
    final dues = await PaymentRepository(database)
        .getDues(memberId: memberId, kittyId: kittyId, refreshPenalties: false);
    final payouts = (await PayoutRepository(database).getActivitiesForMember(
      memberId,
    )).where((activity) => activity.kittyId == kittyId).toList(growable: false);
    final netPayablePaise = dues.fold<int>(
      0,
      (total, due) =>
          total +
          due.due.amountPaise -
          due.due.dividendCreditPaise +
          due.due.penaltyPaise,
    );
    final paidPaise = dues.fold<int>(
      0,
      (total, due) => total + due.amountPaidPaise,
    );
    var outstandingPaise = 0;
    var overpaidPaise = 0;
    for (final due in dues) {
      final net =
          due.due.amountPaise -
          due.due.dividendCreditPaise +
          due.due.penaltyPaise;
      if (net > due.amountPaidPaise) {
        outstandingPaise += net - due.amountPaidPaise;
      } else if (due.amountPaidPaise > net) {
        overpaidPaise += due.amountPaidPaise - net;
      }
    }
    final payoutPaise = payouts.fold<int>(
      0,
      (total, payout) => total + payout.allocationPaise,
    );
    return SelectedKittyMemberSummary(
      kittyName: kitty.name,
      netPayablePaise: netPayablePaise,
      paidPaise: paidPaise,
      outstandingPaise: outstandingPaise,
      overpaidPaise: overpaidPaise,
      payoutPaise: payoutPaise,
    );
  }

  Future<FinancialReport> createMemberReport(
    String memberId, {
    DateTime? asOf,
  }) async {
    final generatedAt = asOf ?? DateTime.now();
    final member = await (database.select(
      database.members,
    )..where((row) => row.id.equals(memberId))).getSingle();
    final ledger = PaymentRepository(database);
    final dues = await ledger.getDues(
      memberId: memberId,
      asOf: generatedAt,
      refreshPenalties: true,
    );
    final dueIds = dues.map((due) => due.due.id).toList(growable: false);
    final payments = dueIds.isEmpty
        ? <Payment>[]
        : await (database.select(
            database.payments,
          )..where((payment) => payment.dueId.isIn(dueIds))).get();
    final paymentsByDue = <String, List<Payment>>{};
    for (final payment in payments) {
      paymentsByDue.putIfAbsent(payment.dueId, () => []).add(payment);
    }
    final normalizedDues = dues
        .map((row) {
          final duePayments = paymentsByDue[row.due.id] ?? const <Payment>[];
          return _normalizeDue(row, duePayments);
        })
        .toList(growable: false);
    final payoutActivities = await PayoutRepository(database)
        .getActivitiesForMember(memberId);
    final payouts = payoutActivities
        .map(
          (activity) => FinancialReportPayout(
            kittyName: activity.kittyName,
            cycleNumber: activity.cycleNumber,
            slotNumber: activity.slotNumber,
            memberName: member.name,
            date: DateTime.fromMillisecondsSinceEpoch(activity.payout.paidAt),
            amountPaise: activity.allocationPaise,
            mode: activity.payout.paymentMode,
          ),
        )
        .toList(growable: false);
    return FinancialReport(
      entityName: member.name,
      generatedAt: generatedAt,
      dues: normalizedDues,
      payouts: payouts,
    );
  }

  Future<FinancialReport> createKittyReport(
    String kittyId, {
    DateTime? asOf,
  }) async {
    final generatedAt = asOf ?? DateTime.now();
    final kitty = await (database.select(
      database.kitties,
    )..where((row) => row.id.equals(kittyId))).getSingle();
    final ledger = PaymentRepository(database);
    final dues = await ledger.getDues(
      kittyId: kittyId,
      asOf: generatedAt,
      refreshPenalties: true,
    );
    final dueIds = dues.map((due) => due.due.id).toList(growable: false);
    final payments = dueIds.isEmpty
        ? <Payment>[]
        : await (database.select(
            database.payments,
          )..where((payment) => payment.dueId.isIn(dueIds))).get();
    final paymentsByDue = <String, List<Payment>>{};
    for (final payment in payments) {
      paymentsByDue.putIfAbsent(payment.dueId, () => []).add(payment);
    }
    final normalizedDues = dues
        .map((row) {
          final duePayments = paymentsByDue[row.due.id] ?? const <Payment>[];
          return _normalizeDue(row, duePayments);
        })
        .toList(growable: false);

    final payoutRows = await database
        .customSelect(
          '''
          SELECT c.cycle_number AS cycle_number,
                 p.paid_at AS paid_at,
                 p.payment_mode AS payment_mode,
                 pa.amount_paise AS allocation_paise,
                 m.name AS member_name,
                 s.slot_number AS slot_number
          FROM payouts p
          JOIN kitty_cycles c ON c.id = p.cycle_id
          JOIN payout_allocations pa ON pa.payout_id = p.id
          JOIN slot_holders h ON h.id = pa.slot_holder_id
          JOIN kitty_slots s ON s.id = h.slot_id
          JOIN members m ON m.id = h.member_id
          WHERE c.kitty_id = ?
          ORDER BY p.paid_at ASC, c.cycle_number ASC, m.name ASC
          ''',
          variables: [Variable.withString(kittyId)],
        )
        .get();
    final payouts = payoutRows
        .map(
          (row) => FinancialReportPayout(
            kittyName: kitty.name,
            cycleNumber: row.read<int>('cycle_number'),
            slotNumber: row.read<int>('slot_number'),
            memberName: row.read<String>('member_name'),
            date: DateTime.fromMillisecondsSinceEpoch(row.read<int>('paid_at')),
            amountPaise: row.read<int>('allocation_paise'),
            mode: row.read<String>('payment_mode'),
          ),
        )
        .toList(growable: false);
    return FinancialReport(
      entityName: kitty.name,
      generatedAt: generatedAt,
      dues: normalizedDues,
      payouts: payouts,
    );
  }

  FinancialReportDue _normalizeDue(
    LedgerDueRow row,
    List<Payment> duePayments,
  ) {
    final sortedPayments = [...duePayments]
      ..sort((left, right) => left.paidAt.compareTo(right.paidAt));
    final paid = sortedPayments.fold<int>(
      0,
      (total, payment) => total + payment.amountPaise,
    );
    final netPayable =
        row.due.amountPaise -
        row.due.dividendCreditPaise +
        row.due.penaltyPaise;
    final outstanding = netPayable > paid ? netPayable - paid : 0;
    final overpaid = paid > netPayable ? paid - netPayable : 0;
    return FinancialReportDue(
      kittyName: row.kittyName,
      cycleNumber: row.cycleNumber,
      slotNumber: row.slotNumber,
      dueDate: row.dueDate,
      status: row.status.label,
      memberName: row.memberName,
      installmentPaise: row.due.amountPaise,
      dividendCreditPaise: row.due.dividendCreditPaise,
      penaltyPaise: row.due.penaltyPaise,
      netPayablePaise: netPayable,
      paidPaise: paid,
      outstandingPaise: outstanding,
      overpaidPaise: overpaid,
      payments: sortedPayments
          .map(
            (payment) => FinancialReportPayment(
              date: DateTime.fromMillisecondsSinceEpoch(payment.paidAt),
              amountPaise: payment.amountPaise,
              mode: payment.paymentMode,
              reference: payment.reference,
            ),
          )
          .toList(growable: false),
    );
  }
}
