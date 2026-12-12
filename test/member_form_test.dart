import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/main.dart';

void main() {
  testWidgets('creates and lists a member', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await tester.pumpWidget(KittyManagerApp(database: database));

    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add member'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('member-name')),
      'Asha Singh',
    );
    await tester.enterText(find.byType(TextFormField).at(1), '9876543210');
    await tester.tap(find.text('Save member'));
    await tester.pumpAndSettle();

    expect(find.text('Asha Singh'), findsOneWidget);
    expect(find.text('9876543210'), findsOneWidget);
  });
}
