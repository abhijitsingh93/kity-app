import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/main.dart';

void main() {
  testWidgets('rapid kitty search applies only the final stable text', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(
      KittyRecord(
        id: 'kitty',
        name: 'Existing kitty',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 1,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2026, 1, 1),
        graceDays: 0,
        createdAt: DateTime(2025, 12, 1),
      ),
    );

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('kitty-search')), 'First');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byKey(const ValueKey('kitty-search')), 'Final');
    await tester.pump(const Duration(milliseconds: 250));

    expect(
      find.text('No kitties match this search or filter.'),
      findsOneWidget,
    );
  });

  testWidgets('creates a kitty after validating required fields', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await tester.pumpWidget(KittyManagerApp(database: database));

    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New kitty'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('kitty-name')),
      'Neighborhood group',
    );
    await tester.enterText(
      find.byKey(const ValueKey('installment-amount')),
      '2500',
    );
    await tester.enterText(find.byKey(const ValueKey('cycle-count')), '10');
    await tester.tap(find.text('Create kitty'));
    await tester.pumpAndSettle();

    expect(find.text('Neighborhood group'), findsOneWidget);
  });

  testWidgets('saves a fixed late fee and grace period', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await tester.pumpWidget(KittyManagerApp(database: database));

    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New kitty'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('kitty-name')),
      'Late fee group',
    );
    await tester.enterText(
      find.byKey(const ValueKey('installment-amount')),
      '2500',
    );
    await tester.enterText(find.byKey(const ValueKey('cycle-count')), '10');
    await tester.drag(find.byType(ListView).last, const Offset(0, -600));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('grace-days')), '2');
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('late-fee-kind')),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.byKey(const ValueKey('late-fee-kind')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fixed amount').last);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('late-fee-value')),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.enterText(
      find.byKey(const ValueKey('late-fee-value')),
      '15.5',
    );
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final kitty = (await database.select(database.kitties).get()).single;
    expect(kitty.graceDays, 2);
    expect(kitty.lateFeeKind, 'fixed');
    expect(kitty.lateFeePaise, 1550);
  });
}
