import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/draws/draw_repository.dart';
import 'package:kitty_manager/features/draws/payout_repository.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/ledger/payment_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  test('offline kitty payment draw payout workflow completes atomically', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = KittyRecord(
      id: 'offline-kitty',
      name: 'Offline Group',
      mode: KittyMode.luckyDraw,
      installmentPaise: 10000,
      cycleCount: 1,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime.utc(2026, 1, 1),
      graceDays: 0,
      createdAt: DateTime.utc(2025, 12, 1),
    );
    await KittyRepository(database).save(kitty);
    await MemberRepository(database).save(
      MemberRecord(
        id: 'offline-member',
        name: 'Offline Member',
        createdAt: DateTime.utc(2025, 12, 1),
      ),
    );
    final enrollment = EnrollmentRepository(database);
    final slotId = await enrollment.createSlot(
      kittyId: kitty.id,
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'offline-member', shareBasisPoints: 10000),
      ],
    );
    expect(slotId, isNotEmpty);

    final dues = await database.select(database.installmentDues).get();
    await PaymentRepository(database).recordPayment(
      dueId: dues.single.id,
      amountPaise: 10000,
      paidAt: DateTime.utc(2026, 1, 1),
      mode: PaymentMode.cash,
    );

    final drawCycle = (await DrawRepository(database).getCycles(kitty.id)).single;
    await DrawRepository(database).selectManualWinner(
      cycleId: drawCycle.cycleId,
      memberId: 'offline-member',
    );
    final payoutSummary = (await PayoutRepository(database).getCycles(kitty.id)).single;
    await PayoutRepository(database).recordPayout(
      cycleId: payoutSummary.id,
      slotId: payoutSummary.slotOptions.single.id,
      paidAt: DateTime.utc(2026, 1, 2),
      paymentMode: PaymentMode.cash,
      allocationsByHolderId: {
        payoutSummary.slotOptions.single.holders.single.id: 10000,
      },
    );

    expect(await database.select(database.payments).get(), hasLength(1));
    expect(await database.select(database.payouts).get(), hasLength(1));
  });
}
