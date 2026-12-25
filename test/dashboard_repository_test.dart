import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/dashboard/dashboard_repository.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/ledger/payment_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  test(
    'dashboard load has a measured baseline for representative local data',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);

      for (var index = 0; index < 30; index++) {
        await KittyRepository(database).save(
          KittyRecord(
            id: 'benchmark-kitty-$index',
            name: 'Benchmark group $index',
            mode: KittyMode.luckyDraw,
            installmentPaise: 10000,
            cycleCount: 12,
            frequency: CycleFrequency.monthly,
            firstDueDate: DateTime.utc(2026, 1, 1),
            graceDays: 0,
            createdAt: DateTime.utc(2025, 12, 1),
          ),
        );
      }

      final stopwatch = Stopwatch()..start();
      final snapshot = await DashboardRepository(database)
          .load(now: DateTime.utc(2026, 1, 15));
      stopwatch.stop();
      debugPrint(
        'Dashboard baseline: ${stopwatch.elapsedMilliseconds} ms '
        'for ${snapshot.activeKitties} active kitties',
      );

      expect(snapshot.activeKitties, 30);
    },
  );

  test('dashboard aggregates active local records while offline', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    final kitty = KittyRecord(
      id: 'kitty',
      name: 'Lucky group',
      mode: KittyMode.luckyDraw,
      installmentPaise: 10000,
      cycleCount: 2,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime.utc(2026, 1, 1),
      graceDays: 0,
      createdAt: DateTime.utc(2025, 12, 1),
    );
    await KittyRepository(database).save(kitty);
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member',
        name: 'Member',
        createdAt: DateTime.utc(2025, 12, 1),
      ),
    );
    await EnrollmentRepository(database).createSlot(
      kittyId: 'kitty',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
      ],
    );

    final snapshot = await DashboardRepository(database)
        .load(now: DateTime.utc(2026, 1, 15));
    expect(snapshot.activeKitties, 1);
    expect(snapshot.monthlyTargetPaise, 10000);
    expect(snapshot.monthlyCollectedPaise, 0);
    expect(snapshot.upcomingDraws, isNotEmpty);
    expect(snapshot.hasKitties, isTrue);
    expect(snapshot.hasMembers, isTrue);
    expect(snapshot.hasSlots, isTrue);
    expect(snapshot.hasPayments, isFalse);
    expect(snapshot.upcomingDraws.single.kittyId, 'kitty');

    final cycle = (await database.select(database.kittyCycles).get()).first;
    final due = (await database.select(database.installmentDues).get()).first;
    await PaymentRepository(database).recordPayment(
      dueId: due.id,
      amountPaise: 4000,
      paidAt: DateTime.utc(2026, 1, 15),
      mode: PaymentMode.cash,
    );

    final refreshed = await DashboardRepository(database)
        .load(now: DateTime.utc(2026, 1, 15));
    expect(refreshed.monthlyCollectedPaise, 4000);
    expect(refreshed.hasPayments, isTrue);
    expect(cycle.cycleNumber, 1);
  });

  test('upcoming draws keep local dates and include draws due today', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await KittyRepository(database).save(
      KittyRecord(
        id: 'today-kitty',
        name: 'Today group',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 1,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2026, 12, 13),
        graceDays: 0,
        createdAt: DateTime(2026, 12, 1),
      ),
    );

    final snapshot = await DashboardRepository(database)
        .load(now: DateTime(2026, 12, 13, 18));

    expect(snapshot.upcomingDraws, hasLength(1));
    expect(snapshot.upcomingDraws.single.dueAt.isUtc, isFalse);
    expect(snapshot.upcomingDraws.single.dueAt.year, 2026);
    expect(snapshot.upcomingDraws.single.dueAt.month, 12);
    expect(snapshot.upcomingDraws.single.dueAt.day, 13);
  });
}
