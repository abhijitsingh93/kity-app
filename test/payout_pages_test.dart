import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/draws/draw_repository.dart';
import 'package:kitty_manager/features/draws/payout_pages.dart';
import 'package:kitty_manager/features/draws/payout_repository.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/ledger/payment_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  testWidgets('records a payout from the cycle form', (tester) async {
    final fixture = await _createFixture();
    addTearDown(fixture.database.close);
    await tester.pumpWidget(
      MaterialApp(
        home: PayoutCyclesPage(
          kitty: fixture.kitty,
          repository: PayoutRepository(fixture.database),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Record payout'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Payout amount:'), findsOneWidget);
    await tester.tap(find.text('Save payout'));
    await tester.pumpAndSettle();

    expect(
      await fixture.database.select(fixture.database.payouts).get(),
      hasLength(1),
    );
  });

  testWidgets('cancelling correction preserves payout and audit history', (
    tester,
  ) async {
    final fixture = await _createFixture();
    addTearDown(fixture.database.close);
    final cycle = (await DrawRepository(
      fixture.database,
    ).getCycles(fixture.kitty.id)).single;
    final repository = PayoutRepository(fixture.database);
    final summary = (await repository.getCycles(fixture.kitty.id)).single;
    final slot = summary.slotOptions.single;
    await repository.recordPayout(
      cycleId: cycle.cycleId,
      slotId: slot.id,
      paidAt: DateTime(2026, 1, 2),
      paymentMode: PaymentMode.upi,
      allocationsByHolderId: {slot.holders.single.id: 20000},
    );
    final oldPayout = (await fixture.database
        .select(fixture.database.payouts)
        .getSingle());
    final oldAuditCount =
        (await fixture.database.select(fixture.database.auditEntries).get())
            .length;

    await tester.pumpWidget(
      MaterialApp(
        home: PayoutCyclesPage(kitty: fixture.kitty, repository: repository),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Correct payout'));
    await tester.pumpAndSettle();
    expect(find.text('Correct past payout?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    final currentPayout = (await fixture.database
        .select(fixture.database.payouts)
        .getSingle());
    expect(currentPayout, oldPayout);
    expect(
      (await fixture.database.select(fixture.database.auditEntries).get())
          .length,
      oldAuditCount,
    );
  });
}

Future<_PayoutFixture> _createFixture() async {
  final database = AppDatabase.forTesting(NativeDatabase.memory());
  final kitty = KittyRecord(
    id: 'kitty',
    name: 'Lucky group',
    mode: KittyMode.luckyDraw,
    installmentPaise: 10000,
    cycleCount: 1,
    frequency: CycleFrequency.monthly,
    firstDueDate: DateTime(2026, 1, 1),
    graceDays: 0,
    createdAt: DateTime(2025, 12, 1),
  );
  await KittyRepository(database).save(kitty);
  final members = MemberRepository(database);
  for (final id in ['member-a', 'member-b']) {
    await members.save(
      MemberRecord(id: id, name: id, createdAt: DateTime(2025, 12, 1)),
    );
  }
  final enrollments = EnrollmentRepository(database);
  await enrollments.createSlot(
    kittyId: kitty.id,
    slotNumber: 1,
    holders: const [
      SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
    ],
  );
  await enrollments.createSlot(
    kittyId: kitty.id,
    slotNumber: 2,
    holders: const [
      SlotHolderInput(memberId: 'member-b', shareBasisPoints: 10000),
    ],
  );
  final cycle = (await DrawRepository(database).getCycles(kitty.id)).single;
  await DrawRepository(database)
      .selectManualWinner(cycleId: cycle.cycleId, memberId: 'member-a');
  return _PayoutFixture(database: database, kitty: kitty);
}

class _PayoutFixture {
  const _PayoutFixture({required this.database, required this.kitty});

  final AppDatabase database;
  final KittyRecord kitty;
}
