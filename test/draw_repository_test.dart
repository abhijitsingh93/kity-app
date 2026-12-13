import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/draws/draw_repository.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  test(
    'excludes a previous winner even when they hold multiple slots',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database).save(_kitty());
      final members = MemberRepository(database);
      for (final id in ['member-a', 'member-b', 'member-c']) {
        await members.save(_member(id));
      }
      final enrollments = EnrollmentRepository(database);
      for (final slotNumber in [1, 2]) {
        await enrollments.createSlot(
          kittyId: 'kitty',
          slotNumber: slotNumber,
          holders: const [
            SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
          ],
        );
      }
      await enrollments.createSlot(
        kittyId: 'kitty',
        slotNumber: 3,
        holders: const [
          SlotHolderInput(memberId: 'member-b', shareBasisPoints: 10000),
        ],
      );
      await enrollments.createSlot(
        kittyId: 'kitty',
        slotNumber: 4,
        holders: const [
          SlotHolderInput(memberId: 'member-c', shareBasisPoints: 10000),
        ],
      );
      final repository = DrawRepository(database);
      final cycles = await repository.getCycles('kitty');

      await repository.selectManualWinner(
        cycleId: cycles[0].cycleId,
        memberId: 'member-a',
      );
      final wins = await repository.getWinsForMember('member-a');
      expect(wins, hasLength(1));
      expect(wins.single.kittyId, 'kitty');
      expect(wins.single.result.cycleId, cycles[0].cycleId);
      expect(await repository.getWinsForMember('member-b'), isEmpty);
      final eligible = await repository.getEligibleMembers(
        kittyId: 'kitty',
        cycleId: cycles[1].cycleId,
      );
      expect(eligible.map((member) => member.id), ['member-b', 'member-c']);

      final duesForWinner = await (database.select(database.installmentDues))
          .get();
      expect(duesForWinner, hasLength(12));
    },
  );

  test(
    'locks and audits a winner override with before and after values',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database).save(_kitty());
      final members = MemberRepository(database);
      for (final id in ['member-a', 'member-b', 'member-c']) {
        await members.save(_member(id));
      }
      for (var index = 0; index < 3; index++) {
        await EnrollmentRepository(database).createSlot(
          kittyId: 'kitty',
          slotNumber: index + 1,
          holders: [
            SlotHolderInput(
              memberId: 'member-${String.fromCharCode(97 + index)}',
              shareBasisPoints: 10000,
            ),
          ],
        );
      }
      final repository = DrawRepository(database);
      final cycle = (await repository.getCycles('kitty')).first;
      await repository.selectManualWinner(
        cycleId: cycle.cycleId,
        memberId: 'member-a',
      );
      expect((await repository.lockResult(cycle.cycleId)).isLocked, isTrue);

      final overridden = await repository.overrideWinner(
        cycleId: cycle.cycleId,
        memberId: 'member-b',
      );
      expect(overridden.winnerId, 'member-b');
      expect(overridden.isLocked, isTrue);

      final audit =
          await (database.select(database.auditEntries)
                ..where((entry) => entry.entityType.equals('draw'))
                ..orderBy([(entry) => OrderingTerm.asc(entry.createdAt)]))
              .get();
      expect(audit.map((entry) => entry.action), [
        'draw_selected',
        'draw_locked',
        'draw_overridden',
      ]);
      final override =
          jsonDecode(audit.last.payloadJson) as Map<String, dynamic>;
      expect(override['before']['winnerMemberId'], 'member-a');
      expect(override['after']['winnerMemberId'], 'member-b');
      expect(override['after']['locked'], isTrue);
    },
  );

  test(
    'random draw selects an eligible member and reports no eligible winner',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database).save(_kitty(cycleCount: 2));
      await MemberRepository(database).save(_member('member-a'));
      await MemberRepository(database).save(_member('member-b'));
      for (var index = 0; index < 2; index++) {
        await EnrollmentRepository(database).createSlot(
          kittyId: 'kitty',
          slotNumber: index + 1,
          holders: [
            SlotHolderInput(
              memberId: 'member-${String.fromCharCode(97 + index)}',
              shareBasisPoints: 10000,
            ),
          ],
        );
      }
      final repository = DrawRepository(database);
      final cycles = await repository.getCycles('kitty');
      final firstWinner = await repository.selectRandomWinner(
        cycles[0].cycleId,
      );
      expect({'member-a', 'member-b'}, contains(firstWinner.winnerId));
      final secondWinner = await repository.selectRandomWinner(
        cycles[1].cycleId,
      );
      expect(secondWinner.winnerId, isNot(firstWinner.winnerId));

      final extraKittyCycle = await database
          .into(database.kittyCycles)
          .insertReturning(
            KittyCyclesCompanion.insert(
              id: 'extra-cycle',
              kittyId: 'kitty',
              cycleNumber: 3,
              dueAt: DateTime(2026, 3, 1).millisecondsSinceEpoch,
            ),
          );
      await expectLater(
        repository.selectRandomWinner(extraKittyCycle.id),
        throwsStateError,
      );
    },
  );
}

KittyRecord _kitty({int cycleCount = 3}) {
  return KittyRecord(
    id: 'kitty',
    name: 'Lucky group',
    mode: KittyMode.luckyDraw,
    installmentPaise: 10000,
    cycleCount: cycleCount,
    frequency: CycleFrequency.monthly,
    firstDueDate: DateTime(2026, 1, 1),
    graceDays: 0,
    createdAt: DateTime(2025, 12, 1),
  );
}

MemberRecord _member(String id) {
  return MemberRecord(id: id, name: id, createdAt: DateTime(2025, 12, 1));
}
