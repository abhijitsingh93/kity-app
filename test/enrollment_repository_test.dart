import 'package:drift/native.dart';
import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_reliability_repository.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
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

KittyRecord _kitty({required String id, int installmentPaise = 10000}) {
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
  );
}

MemberRecord _member({required String id}) {
  return MemberRecord(id: id, name: id, createdAt: DateTime(2025, 12, 1));
}
