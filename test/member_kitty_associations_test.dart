import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/features/members/member_kitty_associations_page.dart';
import 'package:kitty_manager/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('associations show a loading indicator while reading', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final member = _member();
    await MemberRepository(database).save(member);

    await tester.pumpWidget(
      MaterialApp(
        home: MemberKittyAssociationsPage(database: database, member: member),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets('empty associations allow enrollment and cancellation is safe', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final member = _member();
    await MemberRepository(database).save(member);
    await KittyRepository(database).save(_kitty(id: 'kitty-a'));

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    await _openAssociations(tester);

    expect(find.text('No kitty enrollments yet'), findsOneWidget);
    expect(find.text('Enroll in another kitty'), findsOneWidget);
    await tester.tap(find.text('Enroll in another kitty'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<DropdownButtonFormField<String>>(
            find.byKey(const ValueKey('enrollment-holder-0')),
          )
          .initialValue,
      member.id,
    );

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(await database.select(database.kittySlots).get(), isEmpty);
    expect(find.text('No kitty enrollments yet'), findsOneWidget);
  });

  testWidgets(
    'additional enrollment preserves and lists existing kitty slots',
    (tester) async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final member = _member();
      await MemberRepository(database).save(member);
      await KittyRepository(database).save(_kitty(id: 'kitty-a'));
      await KittyRepository(database)
          .save(_kitty(id: 'kitty-b', name: 'Second group'));
      final enrollments = EnrollmentRepository(database);
      await enrollments.createSlot(
        kittyId: 'kitty-a',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
        ],
      );

      await tester.pumpWidget(KittyManagerApp(database: database));
      await tester.tap(find.text('Members'));
      await tester.pumpAndSettle();
      await _openAssociations(tester);

      expect(find.text('Lucky group · Slot 1'), findsOneWidget);
      expect(
        find.textContaining('100% share · Active slot · Active kitty'),
        findsOneWidget,
      );
      await tester.tap(find.text('Enroll in another kitty'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<DropdownButtonFormField<String>>(
              find.byKey(const ValueKey('enrollment-holder-0')),
            )
            .initialValue,
        member.id,
      );
      await tester.tap(find.byKey(const ValueKey('enrollment-kitty')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Second group').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create slot'));
      await tester.pumpAndSettle();

      expect(find.text('Lucky group · Slot 1'), findsOneWidget);
      expect(find.text('Second group · Slot 1'), findsOneWidget);
      expect(await database.select(database.kittySlots).get(), hasLength(2));
      expect(await database.select(database.slotHolders).get(), hasLength(2));
    },
  );

  testWidgets('association errors are reported in the screen', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final member = _member();
    await MemberRepository(database).save(member);
    await database.close();

    await tester.pumpWidget(
      MaterialApp(
        home: MemberKittyAssociationsPage(database: database, member: member),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Could not load kitty enrollments:'),
      findsOneWidget,
    );
  });
}

Future<void> _openAssociations(WidgetTester tester) async {
  await tester.tap(find.byType(PopupMenuButton<String>).first);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Kitty enrollments'));
  await tester.pumpAndSettle();
}

KittyRecord _kitty({required String id, String? name}) {
  return KittyRecord(
    id: id,
    name: name ?? 'Lucky group',
    mode: KittyMode.luckyDraw,
    installmentPaise: 10000,
    cycleCount: 2,
    frequency: CycleFrequency.monthly,
    firstDueDate: DateTime(2026, 12, 1),
    graceDays: 0,
    createdAt: DateTime(2026, 11, 1),
  );
}

MemberRecord _member() {
  return MemberRecord(
    id: 'member',
    name: 'Asha Singh',
    createdAt: DateTime(2026, 11, 1),
  );
}
