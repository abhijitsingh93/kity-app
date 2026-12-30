import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/features/members/member_pages.dart';
import 'package:kitty_manager/main.dart';

void main() {
  testWidgets('rapid member search applies only the final stable text', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member',
        name: 'Existing member',
        createdAt: DateTime(2025, 12, 1),
      ),
    );

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('member-search')),
      'First',
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(
      find.byKey(const ValueKey('member-search')),
      'Final',
    );
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('No members match this search.'), findsOneWidget);
  });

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
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Asha Singh'), findsOneWidget);
    expect(find.text('9876543210'), findsOneWidget);
  });

  testWidgets('rejects an invalid member and ignores duplicate saves', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = _CountingMemberRepository(database);

    await tester.pumpWidget(
      MaterialApp(home: MemberFormPage(repository: repository)),
    );

    await tester.tap(find.text('Save member'));
    await tester.pump();
    expect(find.text('Enter a member name.'), findsOneWidget);
    expect(repository.saveCount, 0);

    await tester.enterText(
      find.byKey(const ValueKey('member-name')),
      'Duplicate-safe member',
    );
    await tester.tap(find.text('Save'));
    await tester.pump();
    await tester.tap(find.text('Save'), warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(repository.saveCount, 1);
  });
}

class _CountingMemberRepository extends MemberRepository {
  _CountingMemberRepository(super.database);

  int saveCount = 0;

  @override
  Future<void> save(MemberRecord member) async {
    saveCount++;
    await super.save(member);
  }
}
