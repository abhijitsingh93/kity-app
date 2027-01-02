import 'package:drift/native.dart';
import 'package:drift/drift.dart' as drift;
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/draws/auction_calculator.dart';
import 'package:kitty_manager/features/draws/auction_repository.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/ledger/payment_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  test('calculator reconciles pot, commission, payout, and dividends', () {
    final result = calculateAuctionSettlement(
      installmentPaise: 10001,
      activeSlotCount: 3,
      discountPaise: 10000,
      commissionBasisPoints: 1000,
      dividendBasis: DividendBasis.members,
      recipientIds: const ['member-c', 'member-a', 'member-b'],
    );

    expect(result.potPaise, 30003);
    expect(result.commissionPaise, 3000);
    expect(result.payoutPaise, 17003);
    expect(result.dividendsPaise, {
      'member-a': 3334,
      'member-b': 3333,
      'member-c': 3333,
    });
    expect(result.totalDividendsPaise, 10000);
  });

  test('calculator rejects a discount and commission above the pot', () {
    expect(
      () => calculateAuctionSettlement(
        installmentPaise: 10000,
        activeSlotCount: 2,
        discountPaise: 18000,
        commissionBasisPoints: 1500,
        dividendBasis: DividendBasis.slots,
        recipientIds: const ['slot-a', 'slot-b'],
      ),
      throwsArgumentError,
    );
  });

  test(
    'member-based dividends credit next cycle dues exactly in paise',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final kitty = _auctionKitty();
      await KittyRepository(database).save(kitty);
      await _saveMembers(database, ['member-a', 'member-b']);
      final enrollments = EnrollmentRepository(database);
      await enrollments.createSlot(
        kittyId: kitty.id,
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 5000),
          SlotHolderInput(memberId: 'member-b', shareBasisPoints: 5000),
        ],
      );
      await enrollments.createSlot(
        kittyId: kitty.id,
        slotNumber: 2,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
        ],
      );
      final repository = AuctionRepository(database);
      final cycle = (await repository.getCycles(kitty.id)).first;

      final settlement = await repository.settleCycle(
        cycleId: cycle.id,
        discountPaise: 2001,
      );

      expect(settlement.calculation.potPaise, 20000);
      expect(settlement.calculation.commissionPaise, 2000);
      expect(settlement.calculation.payoutPaise, 15999);
      expect(settlement.calculation.totalDividendsPaise, 2001);
      final dividendEntries = await (database.select(
        database.dividendEntries,
      )..where((entry) => entry.cycleId.equals(cycle.id))).get();
      expect(
        dividendEntries.fold<int>(
          0,
          (total, entry) => total + entry.amountPaise,
        ),
        2001,
      );
      expect(dividendEntries.every((entry) => entry.dueId != null), isTrue);
      final nextCycle = (await repository.getCycles(kitty.id))[1];
      final nextCycleDues = await (database.select(
        database.installmentDues,
      )..where((due) => due.cycleId.equals(nextCycle.id))).get();
      expect(
        nextCycleDues.fold<int>(
          0,
          (total, due) => total + due.dividendCreditPaise,
        ),
        2001,
      );
      final dues = await PaymentRepository(database).getDues(kittyId: kitty.id);
      final netNextCyclePrincipal = dues
          .where((due) => due.cycleNumber == nextCycle.cycleNumber)
          .fold<int>(
            0,
            (total, due) => total + due.installmentAfterCreditPaise,
          );
      expect(netNextCyclePrincipal, 17999);
      final firstNextDue = dues.firstWhere(
        (due) => due.cycleNumber == nextCycle.cycleNumber,
      );
      await expectLater(
        PaymentRepository(database).recordPayment(
          dueId: firstNextDue.due.id,
          amountPaise: firstNextDue.outstandingPaise + 1,
          paidAt: DateTime(2026, 2, 1),
          mode: PaymentMode.cash,
        ),
        throwsArgumentError,
      );
      await expectLater(
        repository.settleCycle(cycleId: cycle.id, discountPaise: 100),
        throwsStateError,
      );
    },
  );

  test(
    'slot-based dividends split shared slot credit by holder share',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final kitty = _auctionKitty(
        dividendBasis: DividendBasis.slots,
        dividendDisposition: DividendDisposition.nextInstallment,
        commissionBasisPoints: 0,
      );
      await KittyRepository(database).save(kitty);
      await _saveMembers(database, ['member-a', 'member-b', 'member-c']);
      final enrollments = EnrollmentRepository(database);
      final sharedSlotId = await enrollments.createSlot(
        kittyId: kitty.id,
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 2500),
          SlotHolderInput(memberId: 'member-b', shareBasisPoints: 7500),
        ],
      );
      await enrollments.createSlot(
        kittyId: kitty.id,
        slotNumber: 2,
        holders: const [
          SlotHolderInput(memberId: 'member-c', shareBasisPoints: 10000),
        ],
      );
      final repository = AuctionRepository(database);
      final cycle = (await repository.getCycles(kitty.id)).first;
      final settlement = await repository.settleCycle(
        cycleId: cycle.id,
        discountPaise: 2001,
      );
      final sharedDividend =
          settlement.calculation.dividendsPaise[sharedSlotId]!;

      final entries =
          await (database.select(database.dividendEntries)..where(
                (entry) => drift.Expression.and([
                  entry.cycleId.equals(cycle.id),
                  entry.recipientId.equals(sharedSlotId),
                ]),
              ))
              .get();
      expect(
        entries.fold<int>(0, (sum, entry) => sum + entry.amountPaise),
        sharedDividend,
      );
      final nextCycleId = await _cycleId(database, kitty.id, 2);
      final holderDues =
          await (database.select(database.installmentDues).join([
                drift.innerJoin(
                  database.slotHolders,
                  database.slotHolders.id.equalsExp(
                    database.installmentDues.slotHolderId,
                  ),
                ),
              ])..where(
                drift.Expression.and([
                  database.installmentDues.cycleId.equals(nextCycleId),
                  database.slotHolders.slotId.equals(sharedSlotId),
                ]),
              ))
              .get();
      final creditByMember = {
        for (final row in holderDues)
          row.readTable(database.slotHolders).memberId: row
              .readTable(database.installmentDues)
              .dividendCreditPaise,
      };
      expect(creditByMember, {
        'member-a': sharedDividend * 2500 ~/ 10000,
        'member-b': sharedDividend - (sharedDividend * 2500 ~/ 10000),
      });
    },
  );

  test(
    'separate distribution records each configured dividend recipient',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final kitty = _auctionKitty(
        dividendBasis: DividendBasis.slots,
        dividendDisposition: DividendDisposition.separateDistribution,
        commissionBasisPoints: 0,
      );
      await KittyRepository(database).save(kitty);
      await _saveMembers(database, ['member-a', 'member-b']);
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
      final repository = AuctionRepository(database);
      final cycle = (await repository.getCycles(kitty.id)).first;
      await repository.settleCycle(cycleId: cycle.id, discountPaise: 2001);

      final entries = await (database.select(
        database.dividendEntries,
      )..where((entry) => entry.cycleId.equals(cycle.id))).get();
      expect(entries, hasLength(2));
      expect(entries.map((entry) => entry.recipientType).toSet(), {'slot'});
      expect(entries.map((entry) => entry.disposition).toSet(), {
        'separateDistribution',
      });
      expect(entries.every((entry) => entry.dueId == null), isTrue);
      expect(
        entries.fold<int>(0, (sum, entry) => sum + entry.amountPaise),
        2001,
      );
    },
  );

  test(
    'rejects next-installment dividends on the final cycle atomically',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final kitty = _auctionKitty(cycleCount: 1);
      await KittyRepository(database).save(kitty);
      await MemberRepository(database).save(_member('member-a'));
      await EnrollmentRepository(database).createSlot(
        kittyId: kitty.id,
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
        ],
      );
      final repository = AuctionRepository(database);
      final cycle = (await repository.getCycles(kitty.id)).single;

      await expectLater(
        repository.settleCycle(cycleId: cycle.id, discountPaise: 1000),
        throwsStateError,
      );
      final settlement = await repository.settleCycle(
        cycleId: cycle.id,
        discountPaise: 1000,
        dispositionOverride: DividendDisposition.separateDistribution,
      );
      expect(settlement.disposition, DividendDisposition.separateDistribution);
      final storedCycle = await (database.select(
        database.kittyCycles,
      )..where((row) => row.id.equals(cycle.id))).getSingle();
      expect(storedCycle.bidDiscountPaise, 1000);
      expect(
        await database.select(database.dividendEntries).get(),
        hasLength(1),
      );
      final recordedCycles = await repository.getCycles(kitty.id);
      expect(
        recordedCycles.single.disposition,
        DividendDisposition.separateDistribution,
      );
      expect(await database.select(database.auditEntries).get(), hasLength(1));
    },
  );

  test('corrects auction settlement and recalculates the cycle', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = _auctionKitty();
    await KittyRepository(database).save(kitty);
    await _saveMembers(database, ['member-a', 'member-b']);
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
    final repository = AuctionRepository(database);
    final cycle = (await repository.getCycles(kitty.id)).first;
    await repository.settleCycle(cycleId: cycle.id, discountPaise: 2001);

    await repository.correctSettlement(
      cycleId: cycle.id,
      discountPaise: 3001,
      reason: 'Wrong winning discount',
    );
    final correctedCycle = await (database.select(
      database.kittyCycles,
    )..where((row) => row.id.equals(cycle.id))).getSingle();
    expect(correctedCycle.bidDiscountPaise, 3001);
    expect(correctedCycle.commissionPaise, 2000);
    expect(correctedCycle.payoutPaise, 14999);
    final audit = await (database.select(
      database.auditEntries,
    )..where((entry) => entry.entityType.equals('auction'))).get();
    expect(audit.map((entry) => entry.action), [
      'auction_settled',
      'auction_settlement_corrected',
    ]);
  });
}

Future<void> _saveMembers(AppDatabase database, List<String> ids) async {
  final repository = MemberRepository(database);
  for (final id in ids) {
    await repository.save(_member(id));
  }
}

Future<String> _cycleId(
  AppDatabase database,
  String kittyId,
  int number,
) async {
  final cycle =
      await (database.select(database.kittyCycles)..where(
            (row) => drift.Expression.and([
              row.kittyId.equals(kittyId),
              row.cycleNumber.equals(number),
            ]),
          ))
          .getSingle();
  return cycle.id;
}

KittyRecord _auctionKitty({
  int cycleCount = 3,
  int commissionBasisPoints = 1000,
  DividendBasis dividendBasis = DividendBasis.members,
  DividendDisposition dividendDisposition = DividendDisposition.nextInstallment,
}) {
  return KittyRecord(
    id: 'auction',
    name: 'Auction group',
    mode: KittyMode.auction,
    installmentPaise: 10000,
    cycleCount: cycleCount,
    frequency: CycleFrequency.monthly,
    firstDueDate: DateTime(2026, 1, 1),
    graceDays: 0,
    createdAt: DateTime(2025, 12, 1),
    commissionBasisPoints: commissionBasisPoints,
    dividendBasis: dividendBasis,
    dividendDisposition: dividendDisposition,
  );
}

MemberRecord _member(String id) {
  return MemberRecord(id: id, name: id, createdAt: DateTime(2025, 12, 1));
}
