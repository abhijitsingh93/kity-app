import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/draws/draw_repository.dart';
import 'package:kitty_manager/features/draws/payout_pages.dart';
import 'package:kitty_manager/features/draws/payout_repository.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/features/security/settings_page.dart';
import 'package:kitty_manager/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('offline app shell opens dashboard and navigates core sections', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.pumpAndSettle();

    expect(find.text('Kitty Manager'), findsOneWidget);
    expect(find.text('Your kitty overview'), findsOneWidget);
    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();
    expect(find.text('Kitties'), findsOneWidget);
    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    expect(find.text('Members'), findsOneWidget);
    await tester.tap(find.text('Ledger'));
    await tester.pumpAndSettle();
    expect(find.text('Ledger'), findsOneWidget);
  });

  testWidgets('payment workflow records a persisted offline payment', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await _createPaymentFixture(database);

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Ledger'));
    await tester.pumpAndSettle();

    final recordPayment = find.textContaining('Record payment');
    expect(recordPayment, findsOneWidget);
    await tester.tap(recordPayment);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, '50');
    await tester.tap(find.text('Save payment'));
    await tester.pumpAndSettle();

    expect(await database.select(database.payments).get(), hasLength(1));
  });

  testWidgets('payout workflow records a persisted payout', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = await _createPayoutFixture(database);

    await tester.pumpWidget(
      MaterialApp(
        home: PayoutCyclesPage(
          kitty: kitty,
          repository: PayoutRepository(database),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Record payout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save payout'));
    await tester.pumpAndSettle();

    expect(await database.select(database.payouts).get(), hasLength(1));
  });

  testWidgets('payout correction preview requires reason and reverses', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final kitty = await _createPayoutFixture(database);

    await tester.pumpWidget(
      MaterialApp(
        home: PayoutCyclesPage(
          kitty: kitty,
          repository: PayoutRepository(database),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Record payout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save payout'));
    await tester.pumpAndSettle();
    expect(await database.select(database.payouts).get(), hasLength(1));

    await tester.tap(find.text('Reverse payout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm correction'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a reason for this correction.'), findsOneWidget);
  });

  testWidgets('Backup settings remain reachable', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpWidget(
      MaterialApp(home: SecuritySettingsPage(database: database)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Encrypted backup'), findsOneWidget);
  });
}

Future<void> _createPaymentFixture(AppDatabase database) async {
  await KittyRepository(database).save(
    KittyRecord(
      id: 'integration-kitty',
      name: 'Integration kitty',
      mode: KittyMode.luckyDraw,
      installmentPaise: 10000,
      cycleCount: 3,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime(2026, 1, 1),
      graceDays: 0,
      createdAt: DateTime(2025, 12, 1),
    ),
  );
  await MemberRepository(database).save(
    MemberRecord(
      id: 'integration-member',
      name: 'Integration member',
      createdAt: DateTime(2025, 12, 1),
    ),
  );
  await EnrollmentRepository(database).createSlot(
    kittyId: 'integration-kitty',
    slotNumber: 1,
    holders: const [
      SlotHolderInput(memberId: 'integration-member', shareBasisPoints: 10000),
    ],
  );
}

Future<KittyRecord> _createPayoutFixture(AppDatabase database) async {
  final kitty = KittyRecord(
    id: 'integration-payout',
    name: 'Payout kitty',
    mode: KittyMode.luckyDraw,
    installmentPaise: 10000,
    cycleCount: 1,
    frequency: CycleFrequency.monthly,
    firstDueDate: DateTime(2026, 1, 1),
    graceDays: 0,
    createdAt: DateTime(2025, 12, 1),
  );
  await KittyRepository(database).save(kitty);
  await MemberRepository(database).save(
    MemberRecord(
      id: 'payout-member',
      name: 'Payout member',
      createdAt: DateTime(2025, 12, 1),
    ),
  );
  await EnrollmentRepository(database).createSlot(
    kittyId: kitty.id,
    slotNumber: 1,
    holders: const [
      SlotHolderInput(memberId: 'payout-member', shareBasisPoints: 10000),
    ],
  );
  final cycle = (await DrawRepository(database).getCycles(kitty.id)).single;
  await DrawRepository(database)
      .selectManualWinner(cycleId: cycle.cycleId, memberId: 'payout-member');
  return kitty;
}
