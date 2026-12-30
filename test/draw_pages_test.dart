import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/main.dart';

void main() {
  testWidgets('random draw advances candidate presentation during selection', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(_kitty());
    final members = MemberRepository(database);
    await members.save(_member('member-a'));
    await members.save(_member('member-b'));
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
        SlotHolderInput(memberId: 'member-b', shareBasisPoints: 10000),
      ],
    );

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lucky group'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Random draw'));
    await tester.pump(const Duration(milliseconds: 180));

    expect(find.text('Lucky draw'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1600));
  });

  testWidgets('manual winner can be locked and confirmed override is audited', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(_kitty());
    final members = MemberRepository(database);
    await members.save(_member('member-a'));
    await members.save(_member('member-b'));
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
        SlotHolderInput(memberId: 'member-b', shareBasisPoints: 10000),
      ],
    );

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lucky group'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose manually'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Select winner'));
    await tester.pumpAndSettle();
    expect(find.text('Winner: member-a'), findsOneWidget);

    await tester.tap(find.text('Lock result'));
    await tester.pumpAndSettle();
    expect(find.text('Winner: member-a · Locked'), findsOneWidget);

    await tester.tap(find.text('Override'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Select winner'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Winner: member-a · Locked'), findsOneWidget);
    expect(await database.select(database.auditEntries).get(), hasLength(2));

    await tester.tap(find.text('Override'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Select winner'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm override'));
    await tester.pumpAndSettle();
    expect(find.text('Winner: member-b · Locked'), findsOneWidget);
    expect(await database.select(database.auditEntries).get(), hasLength(3));
  });
}

KittyRecord _kitty() {
  return KittyRecord(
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
}

MemberRecord _member(String id) {
  return MemberRecord(id: id, name: id, createdAt: DateTime(2025, 12, 1));
}
