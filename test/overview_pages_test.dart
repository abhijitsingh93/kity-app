import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/ledger/payment_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/features/overview/detail_pages.dart';
import 'package:kitty_manager/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('primary tab state remains when switching pages', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(_kitty());

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('kitty-search')), 'Lucky');
    await tester.pump(const Duration(milliseconds: 250));

    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();

    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.controller.text, 'Lucky');
    expect(find.text('Lucky group'), findsOneWidget);
  });

  testWidgets('primary list cards expose accessible workflow actions', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = _kitty();
    await KittyRepository(database).save(kitty);
    await MemberRepository(database).save(_member());

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();
    expect(find.text('Lucky group'), findsOneWidget);

    await tester.tap(find.text('Lucky group'));
    await tester.pumpAndSettle();
    expect(find.text('Lucky group draws'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Asha'));
    await tester.pumpAndSettle();
    expect(find.text('Kitties and slots'), findsOneWidget);
  });

  testWidgets('dashboard remains layout-safe at phone and wide windows', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    for (final size in const [
      Size(320, 800),
      Size(400, 800),
      Size(1280, 720),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(KittyManagerApp(database: database));
      await tester.pumpAndSettle();
      expect(find.text('Your kitty overview'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }

    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.pumpAndSettle();
    expect(find.text('Your kitty overview'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dashboard shows setup guidance and opens kitty setup', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.pumpAndSettle();

    expect(find.text('Set up your kitty workspace'), findsOneWidget);
    expect(find.text('Create a kitty'), findsOneWidget);
    expect(find.text('Monthly collections'), findsOneWidget);

    await tester.tap(find.text('Create a kitty'));
    await tester.pumpAndSettle();
    expect(find.text('No kitties yet'), findsOneWidget);
  });

  testWidgets('kitty detail recommends enrollment before cycle activity', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = _kitty();
    await KittyRepository(database).save(kitty);

    await tester.pumpWidget(
      MaterialApp(
        home: KittyDetailPage(database: database, kitty: kitty),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('kitty-next-action')), findsOneWidget);
    expect(find.text('Enroll members'), findsWidgets);
    expect(find.byType(FilledButton), findsOneWidget);
  });

  testWidgets('kitty detail is available without changing kitty tile routing', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = _kitty();
    await KittyRepository(database).save(kitty);
    final member = _member();
    await MemberRepository(database).save(member);
    await EnrollmentRepository(database).createSlot(
      kittyId: kitty.id,
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
      ],
    );

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lucky group').first);
    await tester.pumpAndSettle();
    expect(find.text('Lucky group draws'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byType(PopupMenuButton<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('View details'));
    await tester.pumpAndSettle();

    expect(find.text('Members and slots'), findsOneWidget);
    await _expandSection(tester, 'Members and slots');
    await tester.scrollUntilVisible(
      find.text('Slot 1 · Asha'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Slot 1 · Asha'), findsOneWidget);
    await _expandSection(tester, 'Dues and payments');
    expect(find.text('Dues and payments'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Cycle 1 · Slot 1'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Cycle 1 · Slot 1'));
    await tester.pumpAndSettle();
    expect(find.text('Lucky group · Cycle 1 ledger'), findsOneWidget);
    expect(find.text('Lucky group · Cycle 1'), findsOneWidget);
    expect(find.text('Lucky group · Cycle 2'), findsNothing);
    expect(find.textContaining('Record payment'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await _expandSection(tester, 'Cycles and status');
    expect(find.text('Cycles and status'), findsOneWidget);
    await tester.ensureVisible(find.text('Cycle 1').first);
    await tester.tap(find.text('Cycle 1').first);
    await tester.pumpAndSettle();
    expect(find.text('Lucky group · Cycle 1 draw'), findsOneWidget);
    expect(find.text('Cycle 2'), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await _expandSection(tester, 'Lucky draw results');
    expect(find.text('Lucky draw results'), findsOneWidget);
  });

  testWidgets('member detail shows kitty and cross-kitty activity sections', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = _kitty();
    await KittyRepository(database).save(kitty);
    final member = _member();
    await MemberRepository(database).save(member);
    await EnrollmentRepository(database).createSlot(
      kittyId: kitty.id,
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
      ],
    );

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(PopupMenuButton<String>).first);
    await tester.pumpAndSettle();
    expect(find.text('Edit member'), findsOneWidget);
    expect(find.text('Reliability history'), findsOneWidget);
    await tester.tap(find.text('View activity'));
    await tester.pumpAndSettle();

    expect(find.text('Kitties and slots'), findsOneWidget);
    expect(find.text('Selected kitty financial summary'), findsOneWidget);
    expect(find.text('Financial summary'), findsOneWidget);
    expect(find.text('Net payable'), findsOneWidget);
    expect(find.text('Paid'), findsOneWidget);
    expect(find.text('Payout received'), findsOneWidget);
    await tester.ensureVisible(find.text('Kitties and slots'));
    await tester.pumpAndSettle();
    await _expandSection(tester, 'Kitties and slots');
    expect(find.textContaining('Lucky group · Slot 1'), findsOneWidget);
    await tester.tap(find.textContaining('Lucky group · Slot 1'));
    await tester.pumpAndSettle();
    expect(find.text('Members and slots'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await _expandSection(tester, 'Payments by kitty');
    await tester.scrollUntilVisible(
      find.text('Lucky group · Cycle 1'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Lucky group · Cycle 1'));
    await tester.pumpAndSettle();
    expect(find.text('Lucky group · Cycle 1 ledger'), findsOneWidget);
    expect(find.text('Lucky group · Cycle 1'), findsOneWidget);
    expect(find.text('Lucky group · Cycle 2'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Payments by kitty'), findsOneWidget);
    await _expandSection(tester, 'Lucky draw wins');
    expect(find.text('Lucky draw wins'), findsOneWidget);
    await _expandSection(tester, 'Payout activity');
    expect(find.text('Payout activity'), findsOneWidget);
    await _expandSection(tester, 'Reliability history');
    expect(find.text('Reliability history'), findsOneWidget);
  });

  testWidgets('member detail reports empty sections and read failures', (
    tester,
  ) async {
    final emptyDatabase = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(emptyDatabase.close);
    final member = _member();
    await MemberRepository(emptyDatabase).save(member);

    await tester.pumpWidget(
      MaterialApp(
        home: MemberDetailPage(database: emptyDatabase, member: member),
      ),
    );
    await tester.pumpAndSettle();
    await _expandSection(tester, 'Kitties and slots');
    expect(
      find.text('This member is not enrolled in a kitty yet.'),
      findsOneWidget,
    );
    await _expandSection(tester, 'Payments by kitty');
    expect(find.text('No installment activity is recorded.'), findsOneWidget);

    await emptyDatabase
        .into(emptyDatabase.memberReliability)
        .insert(
          MemberReliabilityCompanion.insert(
            id: 'invalid-tag',
            memberId: member.id,
            tag: 'unknown',
            createdAt: DateTime(2026, 1, 1).millisecondsSinceEpoch,
          ),
        );
    await tester.tap(find.byTooltip('Refresh member details'));
    await tester.pumpAndSettle();
    await _expandSection(tester, 'Reliability history');
    expect(
      find.textContaining('Could not load Reliability history:'),
      findsOneWidget,
    );
  });

  testWidgets('large overview sections expose more rows and a full ledger', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = _kitty();
    final member = _member();
    await KittyRepository(database).save(kitty);
    await MemberRepository(database).save(member);
    final enrollment = EnrollmentRepository(database);
    for (var slotNumber = 1; slotNumber <= 11; slotNumber++) {
      await enrollment.createSlot(
        kittyId: kitty.id,
        slotNumber: slotNumber,
        holders: const [
          SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
        ],
      );
    }

    await tester.pumpWidget(
      MaterialApp(
        home: KittyDetailPage(database: database, kitty: kitty),
      ),
    );
    await tester.pumpAndSettle();
    await _expandSection(tester, 'Dues and payments');

    expect(find.text('Show 10 more'), findsOneWidget);
    expect(find.text('Cycle 1 · Slot 11'), findsNothing);
    expect(find.text('Open full ledger'), findsOneWidget);
    await tester.tap(find.text('Open full ledger'));
    await tester.pumpAndSettle();
    expect(find.text('Lucky group installment ledger'), findsOneWidget);
    expect(find.text('Installment ledger'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView).first, const Offset(0, -600));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show 10 more'));
    await tester.pumpAndSettle();
    expect(find.text('Cycle 1 · Slot 11'), findsOneWidget);
  });

  testWidgets('retail redemption opens the existing confirmation workflow', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = KittyRecord(
      id: 'retail',
      name: 'Gold scheme',
      mode: KittyMode.retailGold,
      installmentPaise: 10000,
      cycleCount: 1,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime(2000, 1, 1),
      graceDays: 0,
      createdAt: DateTime(1999, 12, 1),
      retailBonusKind: RetailBonusKind.freeInstallment,
      redemptionMode: RedemptionMode.cashValue,
    );
    await KittyRepository(database).save(kitty);

    await tester.pumpWidget(
      MaterialApp(
        home: KittyDetailPage(database: database, kitty: kitty),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Mark scheme redeemed'), findsOneWidget);

    await tester.tap(find.text('Mark scheme redeemed'));
    await tester.pumpAndSettle();
    expect(find.text('Mark scheme redeemed?'), findsOneWidget);
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();

    expect(find.text('Mark scheme redeemed'), findsNothing);
    expect(find.text('Retail / Gold · Redeemed · 1 cycles'), findsOneWidget);
    expect(
      (await KittyRepository(database).findById(kitty.id))?.status,
      'redeemed',
    );
  });

  testWidgets(
    'opening and refreshing overviews does not change database state',
    (tester) async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final kitty = KittyRecord(
        id: 'kitty',
        name: 'Lucky group',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 2,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2000, 1, 1),
        graceDays: 0,
        createdAt: DateTime(1999, 12, 1),
        lateFeeKind: 'fixed',
        lateFeePaise: 100,
      );
      final member = _member();
      await KittyRepository(database).save(kitty);
      await MemberRepository(database).save(member);
      await EnrollmentRepository(database).createSlot(
        kittyId: kitty.id,
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
        ],
      );
      final due = (await PaymentRepository(
        database,
      ).getDues(kittyId: kitty.id, refreshPenalties: false)).first;
      await PaymentRepository(database).recordPayment(
        dueId: due.due.id,
        amountPaise: 100,
        paidAt: DateTime(2000, 1, 2),
        mode: PaymentMode.cash,
      );
      final before = await _databaseSnapshot(database);

      await tester.pumpWidget(
        MaterialApp(
          home: KittyDetailPage(database: database, kitty: kitty),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Refresh kitty details'));
      await tester.pumpAndSettle();
      for (final section in [
        'Members and slots',
        'Dues and payments',
        'Cycles and status',
        'Lucky draw results',
        'Payouts',
      ]) {
        await _expandSection(tester, section);
      }

      await tester.pumpWidget(
        MaterialApp(
          home: MemberDetailPage(database: database, member: member),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Refresh member details'));
      await tester.pumpAndSettle();
      for (final section in [
        'Kitties and slots',
        'Payments by kitty',
        'Lucky draw wins',
        'Payout activity',
        'Reliability history',
      ]) {
        await _expandSection(tester, section);
      }

      expect(await _databaseSnapshot(database), equals(before));
    },
  );
}

Future<void> _expandSection(WidgetTester tester, String title) async {
  final heading = find.text(title);
  if (heading.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      heading,
      300,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(heading);
  await tester.tap(heading);
  await tester.pumpAndSettle();
}

Future<Map<String, Object>> _databaseSnapshot(AppDatabase database) async {
  return {
    'kitties': await database.select(database.kitties).get(),
    'members': await database.select(database.members).get(),
    'kittySlots': await database.select(database.kittySlots).get(),
    'slotHolders': await database.select(database.slotHolders).get(),
    'kittyCycles': await database.select(database.kittyCycles).get(),
    'installmentDues': await database.select(database.installmentDues).get(),
    'payments': await database.select(database.payments).get(),
    'payouts': await database.select(database.payouts).get(),
    'payoutAllocations': await database
        .select(database.payoutAllocations)
        .get(),
    'retailValuations': await database.select(database.retailValuations).get(),
    'dividendEntries': await database.select(database.dividendEntries).get(),
    'memberReliability': await database
        .select(database.memberReliability)
        .get(),
    'auditEntries': await database.select(database.auditEntries).get(),
  };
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

MemberRecord _member() {
  return MemberRecord(
    id: 'member',
    name: 'Asha',
    createdAt: DateTime(2025, 12, 1),
  );
}
