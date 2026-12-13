import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';

class DashboardSnapshot {
  const DashboardSnapshot({
    required this.activeKitties,
    required this.monthlyTargetPaise,
    required this.monthlyCollectedPaise,
    required this.overdueDueCount,
    required this.upcomingDraws,
  });

  final int activeKitties;
  final int monthlyTargetPaise;
  final int monthlyCollectedPaise;
  final int overdueDueCount;
  final List<UpcomingDraw> upcomingDraws;
}

class UpcomingDraw {
  const UpcomingDraw({
    required this.kittyName,
    required this.cycleNumber,
    required this.dueAt,
  });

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

    final activeKitties = await (_database.select(
      _database.kitties,
    )..where((row) => row.status.equals('active'))).get();

    var monthlyTargetPaise = 0;
    for (final kitty in activeKitties) {
      final slots =
          await (_database.select(_database.kittySlots)..where(
                (row) =>
                    row.kittyId.equals(kitty.id) & row.isActive.equals(true),
              ))
              .get();
      final cycleCount =
          await (_database.select(_database.kittyCycles)..where(
                (row) =>
                    row.kittyId.equals(kitty.id) &
                    row.dueAt.isBiggerOrEqual(
                      Constant(monthStart.millisecondsSinceEpoch),
                    ) &
                    row.dueAt.isSmallerThan(
                      Constant(nextMonth.millisecondsSinceEpoch),
                    ),
              ))
              .get();
      if (cycleCount.isNotEmpty) {
        monthlyTargetPaise +=
            kitty.installmentPaise * slots.length * cycleCount.length;
      }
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

    final dues = await _database.select(_database.installmentDues).get();
    var overdueDueCount = 0;
    for (final due in dues) {
      final cycle = await (_database.select(
        _database.kittyCycles,
      )..where((row) => row.id.equals(due.cycleId))).getSingle();
      final kitty = await (_database.select(
        _database.kitties,
      )..where((row) => row.id.equals(cycle.kittyId))).getSingle();
      final graceEnd = DateTime.fromMillisecondsSinceEpoch(cycle.dueAt)
          .add(Duration(days: kitty.graceDays));
      if (!reference.isBefore(graceEnd)) {
        final paymentsForDue = await (_database.select(
          _database.payments,
        )..where((row) => row.dueId.equals(due.id))).get();
        final paid = paymentsForDue.fold<int>(
          0,
          (total, payment) => total + payment.amountPaise,
        );
        if (paid < due.amountPaise) overdueDueCount++;
      }
    }

    final upcoming =
        await (_database.select(_database.kittyCycles)..where(
              (row) =>
                  row.dueAt.isBiggerOrEqual(
                    Constant(todayStart.millisecondsSinceEpoch),
                  ) &
                  row.winnerMemberId.isNull(),
            ))
            .get();
    upcoming.sort((a, b) => a.dueAt.compareTo(b.dueAt));
    final upcomingDraws = <UpcomingDraw>[];
    for (final cycle in upcoming.take(5)) {
      final kitty = await (_database.select(
        _database.kitties,
      )..where((row) => row.id.equals(cycle.kittyId))).getSingle();
      if (kitty.mode == 'luckyDraw' || kitty.mode == 'auction') {
        upcomingDraws.add(
          UpcomingDraw(
            kittyName: kitty.name,
            cycleNumber: cycle.cycleNumber,
            dueAt: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
          ),
        );
      }
    }

    return DashboardSnapshot(
      activeKitties: activeKitties.length,
      monthlyTargetPaise: monthlyTargetPaise,
      monthlyCollectedPaise: monthlyCollectedPaise,
      overdueDueCount: overdueDueCount,
      upcomingDraws: upcomingDraws,
    );
  }
}
