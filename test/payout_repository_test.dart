import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/draws/auction_repository.dart';
import 'package:kitty_manager/features/draws/draw_repository.dart';
import 'package:kitty_manager/features/draws/payout_repository.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/ledger/payment_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  test(
    'records and corrects a shared-slot Lucky Draw payout atomically',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database).save(_kitty());
      final members = MemberRepository(database);
      for (final id in ['member-a', 'member-b', 'member-c']) {
        await members.save(_member(id));
      }
      final enrollments = EnrollmentRepository(database);
      final sharedSlotId = await enrollments.createSlot(
        kittyId: 'kitty',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 5000),
          SlotHolderInput(memberId: 'member-b', shareBasisPoints: 5000),
        ],
      );
      await enrollments.createSlot(
        kittyId: 'kitty',
        slotNumber: 2,
        holders: const [
          SlotHolderInput(memberId: 'member-c', shareBasisPoints: 10000),
        ],
      );
      final cycle = (await DrawRepository(database).getCycles('kitty')).first;
      await DrawRepository(database)
          .selectManualWinner(cycleId: cycle.cycleId, memberId: 'member-a');
      final repository = PayoutRepository(database);
      final summary = (await repository.getCycles('kitty')).first;
      expect(summary.expectedAmountPaise, 20000);
      expect(summary.slotOptions.map((slot) => slot.id), [sharedSlotId]);

      await expectLater(
        repository.recordPayout(
          cycleId: cycle.cycleId,
          slotId: sharedSlotId,
          paidAt: DateTime(2026, 1, 5),
          paymentMode: PaymentMode.upi,
          allocationsByHolderId: {
            summary.slotOptions.single.holders[0].id: 10000,
            summary.slotOptions.single.holders[1].id: 9999,
          },
        ),
        throwsArgumentError,
      );
      expect(await database.select(database.payouts).get(), isEmpty);
      final beforeRecord = await (database.select(
        database.kittyCycles,
      )..where((row) => row.id.equals(cycle.cycleId))).getSingle();
      expect(beforeRecord.winnerSlotId, isNull);
      expect(await database.select(database.auditEntries).get(), hasLength(1));

      await repository.recordPayout(
        cycleId: cycle.cycleId,
        slotId: sharedSlotId,
        paidAt: DateTime(2026, 1, 5),
        paymentMode: PaymentMode.upi,
        allocationsByHolderId: {
          summary.slotOptions.single.holders[0].id: 13001,
          summary.slotOptions.single.holders[1].id: 6999,
        },
        receiptUri: 'local/receipt.jpg',
        signatureUri: 'local/signature.png',
      );
      final recorded = (await repository.getCycles('kitty')).first;
      expect(recorded.payout?.amountPaise, 20000);
      expect(recorded.payout?.status, 'paid');
      expect(recorded.payout?.paymentMode, 'upi');
      expect(recorded.payout?.receiptUri, 'local/receipt.jpg');
      expect(recorded.payout?.signatureUri, 'local/signature.png');
      expect(recorded.payoutSlotId, sharedSlotId);
      expect(recorded.allocationsByHolderId.values, containsAll([13001, 6999]));
      final memberAllocation = summary.slotOptions.single.holders.singleWhere(
        (holder) => holder.memberId == 'member-a',
      );
      final activity = await repository.getActivitiesForMember('member-a');
      expect(activity, hasLength(1));
      expect(activity.single.kittyId, 'kitty');
      expect(activity.single.cycleNumber, cycle.cycleNumber);
      expect(activity.single.slotNumber, 1);
      expect(
        activity.single.allocationPaise,
        recorded.allocationsByHolderId[memberAllocation.id],
      );
      final storedCycle = await (database.select(
        database.kittyCycles,
      )..where((row) => row.id.equals(cycle.cycleId))).getSingle();
      expect(storedCycle.payoutStatus, 'paid');
      expect(storedCycle.payoutAt, DateTime(2026, 1, 5).millisecondsSinceEpoch);

      await expectLater(
        repository.recordPayout(
          cycleId: cycle.cycleId,
          slotId: sharedSlotId,
          paidAt: DateTime(2026, 1, 6),
          paymentMode: PaymentMode.cash,
          allocationsByHolderId: {
            summary.slotOptions.single.holders[0].id: 10000,
            summary.slotOptions.single.holders[1].id: 10000,
          },
        ),
        throwsStateError,
      );

      final correctedAllocations = {
        summary.slotOptions.single.holders[0].id: 8000,
        summary.slotOptions.single.holders[1].id: 12000,
      };
      await repository.recordPayout(
        cycleId: cycle.cycleId,
        slotId: sharedSlotId,
        paidAt: DateTime(2026, 1, 7),
        paymentMode: PaymentMode.cash,
        allocationsByHolderId: correctedAllocations,
        confirmedCorrection: true,
      );
      final audit = await (database.select(
        database.auditEntries,
      )..where((entry) => entry.entityType.equals('payout'))).get();
      expect(audit.map((entry) => entry.action), [
        'payout_recorded',
        'payout_corrected',
      ]);
      final correction =
          jsonDecode(audit.last.payloadJson) as Map<String, dynamic>;
      expect(correction['before']['paymentMode'], 'upi');
      expect(correction['after']['paymentMode'], 'cash');
      expect(correction['before']['allocationsByHolderId'], isA<Map>());
      expect(
        (await repository.getCycles('kitty')).first.allocationsByHolderId,
        correctedAllocations,
      );
      expect(
        await database.select(database.payoutAllocations).get(),
        hasLength(2),
      );
    },
  );

  test('records an auction payout only after settlement', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = KittyRecord(
      id: 'auction',
      name: 'Auction group',
      mode: KittyMode.auction,
      installmentPaise: 10000,
      cycleCount: 1,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime(2026, 1, 1),
      graceDays: 0,
      createdAt: DateTime(2025, 12, 1),
      commissionBasisPoints: 1000,
      dividendBasis: DividendBasis.slots,
      dividendDisposition: DividendDisposition.separateDistribution,
    );
    await KittyRepository(database).save(kitty);
    await MemberRepository(database).save(_member('member-a'));
    await MemberRepository(database).save(_member('member-b'));
    await EnrollmentRepository(database).createSlot(
      kittyId: kitty.id,
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
      ],
    );
    await EnrollmentRepository(database).createSlot(
      kittyId: kitty.id,
      slotNumber: 2,
      holders: const [
        SlotHolderInput(memberId: 'member-b', shareBasisPoints: 10000),
      ],
    );
    final auctionCycle = (await AuctionRepository(database).getCycles(kitty.id))
        .single;
    await AuctionRepository(database)
        .settleCycle(cycleId: auctionCycle.id, discountPaise: 2000);
    final summary = (await PayoutRepository(database).getCycles(kitty.id))
        .single;
    expect(summary.expectedAmountPaise, 16000);
    final slot = summary.slotOptions.first;
    await PayoutRepository(database).recordPayout(
      cycleId: summary.id,
      slotId: slot.id,
      paidAt: DateTime(2026, 1, 2),
      paymentMode: PaymentMode.bankTransfer,
      allocationsByHolderId: {slot.holders.single.id: 16000},
    );
    expect(
      (await PayoutRepository(database).getCycles(kitty.id))
          .single
          .payout
          ?.amountPaise,
      16000,
    );
  });

  test('corrects and reverses a payout with audit', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(_kitty());
    await MemberRepository(database).save(_member('member-a'));
    await EnrollmentRepository(database).createSlot(
      kittyId: 'kitty',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
      ],
    );
    final cycle = (await DrawRepository(database).getCycles('kitty')).first;
    await DrawRepository(database)
        .selectManualWinner(cycleId: cycle.cycleId, memberId: 'member-a');
    final payouts = PayoutRepository(database);
    final summary = (await payouts.getCycles('kitty')).first;
    final holder = summary.slotOptions.single.holders.single;
    await payouts.recordPayout(
      cycleId: summary.id,
      slotId: summary.slotOptions.single.id,
      paidAt: DateTime(2026, 1, 2),
      paymentMode: PaymentMode.cash,
      allocationsByHolderId: {holder.id: 10000},
    );

    await payouts.correctPayout(
      cycleId: summary.id,
      slotId: summary.slotOptions.single.id,
      amountPaise: 9000,
      paidAt: DateTime(2026, 1, 3),
      paymentMode: PaymentMode.upi,
      allocationsByHolderId: {holder.id: 9000},
      reason: 'Wrong payout total',
    );
    expect((await payouts.getCycles('kitty')).first.payout?.amountPaise, 9000);

    await payouts.reversePayout(
      cycleId: summary.id,
      reason: 'Payout entered twice',
    );
    expect((await payouts.getCycles('kitty')).first.payout, isNull);
    final audit = await (database.select(
      database.auditEntries,
    )..where((entry) => entry.entityType.equals('payout'))).get();
    expect(
      audit.map((entry) => entry.action),
      containsAll(['payout_recorded', 'payout_corrected', 'payout_reversed']),
    );
  });
}

KittyRecord _kitty() {
  return KittyRecord(
    id: 'kitty',
    name: 'Lucky group',
    mode: KittyMode.luckyDraw,
    installmentPaise: 10000,
    cycleCount: 2,
    frequency: CycleFrequency.monthly,
    firstDueDate: DateTime(2026, 1, 1),
    graceDays: 0,
    createdAt: DateTime(2025, 12, 1),
  );
}

MemberRecord _member(String id) {
  return MemberRecord(id: id, name: id, createdAt: DateTime(2025, 12, 1));
}
