import 'package:drift/native.dart';
import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/ledger/payment_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_reliability_repository.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  test('returns the smallest positive unused slot number per kitty', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(_kitty(id: 'kitty-empty'));
    await KittyRepository(database).save(_kitty(id: 'kitty-gapped'));
    await MemberRepository(database).save(_member(id: 'member-a'));
    final enrollments = EnrollmentRepository(database);

    expect(await enrollments.getNextSlotNumber('kitty-empty'), 1);

    await enrollments.createSlot(
      kittyId: 'kitty-gapped',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
      ],
    );
    await enrollments.createSlot(
      kittyId: 'kitty-gapped',
      slotNumber: 3,
      holders: const [
        SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
      ],
    );

    expect(await enrollments.getNextSlotNumber('kitty-gapped'), 2);
  });

  test('generated slot numbers remain unique within a kitty', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(_kitty(id: 'kitty'));
    await MemberRepository(database).save(_member(id: 'member-a'));
    final enrollments = EnrollmentRepository(database);
    const holders = [
      SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
    ];

    await enrollments.createSlot(
      kittyId: 'kitty',
      slotNumber: 1,
      holders: holders,
    );
    await expectLater(
      enrollments.createSlot(kittyId: 'kitty', slotNumber: 1, holders: holders),
      throwsA(anything),
    );
  });

  test(
    'shared slots split each scheduled installment exactly in paise',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final kittyRepository = KittyRepository(database);
      final memberRepository = MemberRepository(database);
      await kittyRepository.save(_kitty(id: 'kitty', installmentPaise: 10001));
      await memberRepository.save(_member(id: 'member-b'));
      await memberRepository.save(_member(id: 'member-a'));
      final enrollmentRepository = EnrollmentRepository(database);

      final slotId = await enrollmentRepository.createSlot(
        kittyId: 'kitty',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-b', shareBasisPoints: 5000),
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 5000),
        ],
      );

      final holders = await enrollmentRepository.getHolders(slotId);
      final firstCycle =
          await (database.select(database.kittyCycles)
                ..where((cycle) => cycle.kittyId.equals('kitty'))
                ..limit(1))
              .getSingle();
      final dues = <InstallmentDue>[];
      for (final holder in holders) {
        dues.addAll(
          await (database.select(database.installmentDues)..where(
                (due) => Expression.and([
                  due.cycleId.equals(firstCycle.id),
                  due.slotHolderId.equals(holder.id),
                ]),
              ))
              .get(),
        );
      }

      expect(dues.map((due) => due.amountPaise).reduce((a, b) => a + b), 10001);
      final allocationByMember = <String, int>{};
      for (final holder in holders) {
        final due = dues.singleWhere((row) => row.slotHolderId == holder.id);
        allocationByMember[holder.memberId] = due.amountPaise;
      }
      expect(allocationByMember['member-a'], 5001);
      expect(allocationByMember['member-b'], 5000);
    },
  );

  test(
    'a person can hold multiple slots and invalid ratios are rejected',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database).save(_kitty(id: 'kitty'));
      await MemberRepository(database).save(_member(id: 'member-a'));
      final enrollments = EnrollmentRepository(database);

      await enrollments.createSlot(
        kittyId: 'kitty',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
        ],
      );
      await enrollments.createSlot(
        kittyId: 'kitty',
        slotNumber: 2,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
        ],
      );
      await expectLater(
        enrollments.createSlot(
          kittyId: 'kitty',
          slotNumber: 3,
          holders: const [
            SlotHolderInput(memberId: 'member-a', shareBasisPoints: 5000),
          ],
        ),
        throwsArgumentError,
      );

      expect((await enrollments.getSlots('kitty')).length, 2);
    },
  );

  test('lists distinct member shares for the selected kitty slots', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitties = KittyRepository(database);
    await kitties.save(_kitty(id: 'kitty-a'));
    await kitties.save(_kitty(id: 'kitty-b', status: 'completed'));
    final members = MemberRepository(database);
    await members.save(_member(id: 'member-a'));
    await members.save(_member(id: 'member-b'));
    final enrollments = EnrollmentRepository(database);

    final inactiveSlotId = await enrollments.createSlot(
      kittyId: 'kitty-a',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member-a', shareBasisPoints: 6000),
        SlotHolderInput(memberId: 'member-b', shareBasisPoints: 4000),
      ],
    );
    await enrollments.createSlot(
      kittyId: 'kitty-a',
      slotNumber: 2,
      holders: const [
        SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
      ],
    );
    await enrollments.createSlot(
      kittyId: 'kitty-b',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
      ],
    );
    await (database.update(database.kittySlots)
          ..where((slot) => slot.id.equals(inactiveSlotId)))
        .write(const KittySlotsCompanion(isActive: Value(false)));

    final holders = await enrollments.getSlotHoldersForKitty('kitty-a');

    expect(holders, hasLength(3));
    expect(
      holders
          .map(
            (holder) =>
                '${holder.slotNumber}:${holder.memberId}:'
                '${holder.shareBasisPoints}',
          )
          .toList(),
      ['1:member-a:6000', '1:member-b:4000', '2:member-a:10000'],
    );
    expect(holders.map((holder) => holder.slotId).toSet(), hasLength(2));

    final memberSlots = await enrollments.getSlotHoldersForMember('member-a');
    expect(memberSlots, hasLength(3));
    expect(memberSlots.map((slot) => '${slot.kittyId}:${slot.slotNumber}'), [
      'kitty-a:1',
      'kitty-a:2',
      'kitty-b:1',
    ]);
    expect(memberSlots.map((slot) => slot.shareBasisPoints), [
      6000,
      10000,
      10000,
    ]);
    expect(memberSlots.map((slot) => slot.isSlotActive), [false, true, true]);
    expect(memberSlots.map((slot) => slot.kittyStatus), [
      'active',
      'active',
      'completed',
    ]);
    final dues = await PaymentRepository(database)
        .getDues(memberId: 'member-a', refreshPenalties: false);
    expect(dues, hasLength(9));
    expect(
      dues
          .where((due) => due.kittyId == 'kitty-a')
          .map((due) => due.due.amountPaise)
          .toSet(),
      {6000, 10000},
    );
    expect(
      dues
          .where((due) => due.kittyId == 'kitty-b')
          .map((due) => due.due.amountPaise)
          .toSet(),
      {10000},
    );
    final selectedDue = dues.firstWhere((due) => due.kittyId == 'kitty-a');
    final payments = PaymentRepository(database);
    await payments.recordPayment(
      dueId: selectedDue.due.id,
      amountPaise: 1000,
      paidAt: DateTime(2026, 1, 1),
      mode: PaymentMode.cash,
    );
    final duesAfterPayment = await payments.getDues(
      memberId: 'member-a',
      refreshPenalties: false,
    );
    expect(
      duesAfterPayment
          .singleWhere((due) => due.due.id == selectedDue.due.id)
          .amountPaidPaise,
      1000,
    );
    expect(
      duesAfterPayment
          .where((due) => due.kittyId == 'kitty-b')
          .every((due) => due.amountPaidPaise == 0),
      isTrue,
    );
  });

  test(
    'returns an empty list for a member without kitty associations',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await MemberRepository(database).save(_member(id: 'member-a'));

      final associations = await EnrollmentRepository(database)
          .getSlotHoldersForMember('member-a');

      expect(associations, isEmpty);
    },
  );

  test('stores member reliability history in chronological order', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await MemberRepository(database).save(_member(id: 'member-a'));
    final reliability = MemberReliabilityRepository(database);

    final first = await reliability.record(
      memberId: 'member-a',
      tag: ReliabilityTag.watch,
      note: 'One late payment',
    );
    final second = await reliability.record(
      memberId: 'member-a',
      tag: ReliabilityTag.reliable,
    );

    final history = await reliability.getForMember('member-a');
    expect(history.map((record) => record.id), [second.id, first.id]);
  });
}

KittyRecord _kitty({
  required String id,
  int installmentPaise = 10000,
  String status = 'active',
}) {
  return KittyRecord(
    id: id,
    name: id,
    mode: KittyMode.luckyDraw,
    installmentPaise: installmentPaise,
    cycleCount: 3,
    frequency: CycleFrequency.monthly,
    firstDueDate: DateTime(2026, 1, 1),
    graceDays: 0,
    createdAt: DateTime(2025, 12, 1),
    status: status,
  );
}

MemberRecord _member({required String id}) {
  return MemberRecord(id: id, name: id, createdAt: DateTime(2025, 12, 1));
}
