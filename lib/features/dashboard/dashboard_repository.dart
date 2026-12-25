import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';

class DashboardSnapshot {
  const DashboardSnapshot({
    required this.activeKitties,
    required this.monthlyTargetPaise,
    required this.monthlyCollectedPaise,
    required this.overdueDueCount,
    required this.upcomingDraws,
    required this.hasKitties,
    required this.hasMembers,
    required this.hasSlots,
    required this.hasPayments,
  });

  final int activeKitties;
  final int monthlyTargetPaise;
  final int monthlyCollectedPaise;
  final int overdueDueCount;
  final List<UpcomingDraw> upcomingDraws;
  final bool hasKitties;
  final bool hasMembers;
  final bool hasSlots;
  final bool hasPayments;
}

class UpcomingDraw {
  const UpcomingDraw({
    required this.kittyId,
    required this.kittyName,
    required this.cycleNumber,
    required this.dueAt,
  });

  final String kittyId;
  final String kittyName;
  final int cycleNumber;
  final DateTime dueAt;
}

class DashboardRepository {
  DashboardRepository(this._database);

  final AppDatabase _database;

  Future<DashboardSnapshot> load({DateTime? now}) async {
    final reference = (now ?? DateTime.now()).toLocal();
    final monthStart = DateTime(reference.year, reference.month);
    final nextMonth = DateTime(reference.year, reference.month + 1);
    final todayStart = DateTime(reference.year, reference.month, reference.day);

    final activeRows = await _database
        .customSelect(
          '''
          SELECT k.installment_paise AS installment_paise,
                 (SELECT COUNT(*) FROM kitty_slots s
                  WHERE s.kitty_id = k.id AND s.is_active = 1) AS active_slots,
                 (SELECT COUNT(*) FROM kitty_cycles c
                  WHERE c.kitty_id = k.id
                    AND c.due_at >= ? AND c.due_at < ?) AS cycle_count
          FROM kitties k
          WHERE k.status = 'active'
          ''',
          variables: [
            Variable.withInt(monthStart.millisecondsSinceEpoch),
            Variable.withInt(nextMonth.millisecondsSinceEpoch),
          ],
        )
        .get();
    var monthlyTargetPaise = 0;
    for (final row in activeRows) {
      final cycleCount = row.read<int>('cycle_count');
      if (cycleCount == 0) continue;
      monthlyTargetPaise +=
          row.read<int>('installment_paise') *
          row.read<int>('active_slots') *
          cycleCount;
    }

    final payments =
        await (_database.select(_database.payments)..where(
              (row) =>
                  row.paidAt.isBiggerOrEqual(
                    Constant(monthStart.millisecondsSinceEpoch),
                  ) &
                  row.paidAt.isSmallerThan(
                    Constant(nextMonth.millisecondsSinceEpoch),
                  ),
            ))
            .get();
    final monthlyCollectedPaise = payments.fold<int>(
      0,
      (total, payment) => total + payment.amountPaise,
    );

    final overdueRows = await _database.customSelect('''
          SELECT d.id AS due_id,
                 d.amount_paise AS amount_paise,
                 d.dividend_credit_paise AS dividend_credit_paise,
                 c.due_at AS due_at,
                 k.grace_days AS grace_days,
                 COALESCE(SUM(p.amount_paise), 0) AS paid_paise
          FROM installment_dues d
          INNER JOIN kitty_cycles c ON c.id = d.cycle_id
          INNER JOIN kitties k ON k.id = c.kitty_id
          LEFT JOIN payments p ON p.due_id = d.id
          GROUP BY d.id, d.amount_paise, d.dividend_credit_paise,
                   c.due_at, k.grace_days
          ''').get();
    var overdueDueCount = 0;
    for (final row in overdueRows) {
      final dueAt = DateTime.fromMillisecondsSinceEpoch(
        row.read<int>('due_at'),
      );
      final graceEnd = DateTime(
        dueAt.year,
        dueAt.month,
        dueAt.day,
      ).add(Duration(days: row.read<int>('grace_days')));
      final dueAmount =
          row.read<int>('amount_paise') -
          row.read<int>('dividend_credit_paise');
      final paidPaise = row.read<int>('paid_paise');
      if (!reference.isBefore(graceEnd) && paidPaise < dueAmount) {
        overdueDueCount++;
      }
    }

    final upcomingRows = await _database
        .customSelect(
          '''
          SELECT k.id AS kitty_id, k.name AS kitty_name,
                 c.cycle_number AS cycle_number,
                 c.due_at AS due_at
          FROM kitty_cycles c
          INNER JOIN kitties k ON k.id = c.kitty_id
          WHERE c.due_at >= ? AND c.winner_member_id IS NULL
            AND k.mode IN ('luckyDraw', 'auction')
          ORDER BY c.due_at ASC
          LIMIT 5
          ''',
          variables: [Variable.withInt(todayStart.millisecondsSinceEpoch)],
        )
        .get();
    final upcomingDraws = upcomingRows
        .map(
          (row) => UpcomingDraw(
            kittyId: row.read<String>('kitty_id'),
            kittyName: row.read<String>('kitty_name'),
            cycleNumber: row.read<int>('cycle_number'),
            dueAt: DateTime.fromMillisecondsSinceEpoch(row.read<int>('due_at')),
          ),
        )
        .toList(growable: false);

    final kittyCount = await _database
        .customSelect('SELECT COUNT(*) AS value FROM kitties')
        .getSingle();
    final memberCount = await _database
        .customSelect('SELECT COUNT(*) AS value FROM members')
        .getSingle();
    final slotCount = await _database
        .customSelect('SELECT COUNT(*) AS value FROM kitty_slots')
        .getSingle();
    final paymentCount = await _database
        .customSelect('SELECT COUNT(*) AS value FROM payments')
        .getSingle();

    return DashboardSnapshot(
      activeKitties: activeRows.length,
      monthlyTargetPaise: monthlyTargetPaise,
      monthlyCollectedPaise: monthlyCollectedPaise,
      overdueDueCount: overdueDueCount,
      upcomingDraws: upcomingDraws,
      hasKitties: kittyCount.read<int>('value') > 0,
      hasMembers: memberCount.read<int>('value') > 0,
      hasSlots: slotCount.read<int>('value') > 0,
      hasPayments: paymentCount.read<int>('value') > 0,
    );
  }
}
