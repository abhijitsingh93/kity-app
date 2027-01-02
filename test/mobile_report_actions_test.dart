import 'dart:typed_data';
import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/features/reminders/statement_pages.dart';
import 'package:kitty_manager/features/security/settings_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('accounting export reports no kitty without saving', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    var saveCalled = false;

    await tester.pumpWidget(
      MaterialApp(
        home: SecuritySettingsPage(
          database: database,
          accountingFileSaver:
              ({required fileName, required bytes, required mimeType}) async {
                saveCalled = true;
                return Uri.file('/tmp/$fileName');
              },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Export selected kitty accounting CSV'));
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text(
          'Create a kitty before exporting accounting records.',
        ),
      ),
      findsOneWidget,
    );
    expect(saveCalled, isFalse);
  });

  testWidgets('accounting export uses selected kitty and reports save', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await _createKitties(database);
    String? generatedKittyId;
    String? savedFileName;

    await tester.pumpWidget(
      MaterialApp(
        home: SecuritySettingsPage(
          database: database,
          accountingCsvGenerator: (kittyId) {
            generatedKittyId = kittyId;
            return Future.value(Uint8List.fromList([1, 2, 3]));
          },
          accountingFileSaver:
              ({required fileName, required bytes, required mimeType}) async {
                savedFileName = fileName;
                return Uri.file('/tmp/$fileName');
              },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Export selected kitty accounting CSV'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Selected Kitty'));
    await tester.pumpAndSettle();

    await tester.pump();
    expect(generatedKittyId, 'kitty-selected');
    expect(savedFileName, 'accounting-Selected_Kitty.csv');
    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text('Accounting CSV exported.'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('accounting export prevents duplicate submission', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await _createKitties(database);
    var generationCount = 0;
    final completer = Completer<Uint8List>();

    await tester.pumpWidget(
      MaterialApp(
        home: SecuritySettingsPage(
          database: database,
          accountingCsvGenerator: (_) {
            generationCount++;
            return completer.future;
          },
          accountingFileSaver: ({
            required fileName,
            required bytes,
            required mimeType,
          }) async => Uri.file('/tmp/$fileName'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Export selected kitty accounting CSV'));
    await tester.pump();
    await tester.tap(find.text('Selected Kitty'));
    await tester.pump();
    await tester.tap(find.text('Preparing accounting export...').first);
    await tester.pump();

    expect(generationCount, 1);
    completer.complete(Uint8List.fromList([1]));
    await tester.pumpAndSettle();
  });

  testWidgets('encrypted backup export saves a kmb file', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    String? savedFileName;
    Uint8List? savedBytes;

    await tester.pumpWidget(
      MaterialApp(
        home: SecuritySettingsPage(
          database: database,
          backupFileSaver:
              ({required fileName, required bytes, required mimeType}) async {
                savedFileName = fileName;
                savedBytes = bytes;
                return Uri.file('/tmp/$fileName');
              },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextField &&
            widget.decoration?.labelText == 'Backup secret',
      ),
      'test-secret',
    );
    await tester.tap(find.text('Export encrypted backup'));
    await tester.pumpAndSettle();

    expect(savedFileName, 'kitty-manager-backup.kmb');
    expect(savedBytes, isNotNull);
    expect(savedBytes, isNotEmpty);
  });

  testWidgets('accounting export cancellation is distinct', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await _createKitties(database);
    var saveCalled = false;

    await tester.pumpWidget(
      MaterialApp(
        home: SecuritySettingsPage(
          database: database,
          accountingCsvGenerator: (_) =>
              Future.error(StateError('report generation failed')),
          accountingFileSaver:
              ({required fileName, required bytes, required mimeType}) async {
                saveCalled = true;
                return null;
              },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Export selected kitty accounting CSV'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(saveCalled, isFalse);
    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text('Accounting export cancelled.'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('passbook disposal does not update disposed state', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member-passbook-dispose',
        name: 'Dispose Member',
        createdAt: DateTime.utc(2026, 1, 1),
      ),
    );
    final completer = Completer<List<int>>();

    await tester.pumpWidget(
      MaterialApp(
        home: StatementPage(
          database: database,
          passbookGenerator: (_) => completer.future,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Share passbook'));
    await tester.pump();

    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    completer.complete([1, 2, 3]);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('accounting export generation failure is visible', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await _createKitties(database);

    await tester.pumpWidget(
      MaterialApp(
        home: SecuritySettingsPage(
          database: database,
          accountingCsvGenerator: (_) =>
              Future.error(StateError('report generation failed')),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Export selected kitty accounting CSV'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Selected Kitty'));
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.textContaining('Accounting export failed:'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('passbook sharing reports unavailable target', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member-passbook',
        name: 'Asha Singh',
        createdAt: DateTime.utc(2026, 1, 1),
      ),
    );
    String? sharedFileName;

    await tester.pumpWidget(
      MaterialApp(
        home: StatementPage(
          database: database,
          passbookGenerator: (_) =>
              Future.value(Uint8List.fromList([1, 2, 3]).toList()),
          passbookSharer:
              ({
                required bytes,
                required fileName,
                required mimeType,
                required text,
              }) async {
                sharedFileName = fileName;
                return 'unavailable';
              },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Share passbook'));
    await tester.pumpAndSettle();

    expect(sharedFileName, 'Asha_Singh-passbook.pdf');
    expect(find.text('No share target available.'), findsOneWidget);
  });

  testWidgets('member row and passbook icon trigger sharing once', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member-row-passbook',
        name: 'Row Member',
        createdAt: DateTime.utc(2026, 1, 1),
      ),
    );
    var shareCount = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: StatementPage(
          database: database,
          passbookGenerator: (_) async =>
              Uint8List.fromList([1, 2, 3]).toList(),
          passbookSharer:
              ({
                required bytes,
                required fileName,
                required mimeType,
                required text,
              }) async {
                shareCount++;
                return 'success';
              },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Row Member'));
    await tester.pumpAndSettle();
    expect(shareCount, 1);

    await tester.tap(find.byTooltip('Share passbook'));
    await tester.pumpAndSettle();
    expect(shareCount, 2);
  });

  testWidgets('passbook generation failure is visible', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member-passbook-failure',
        name: 'Failure Member',
        createdAt: DateTime.utc(2026, 1, 1),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: StatementPage(
          database: database,
          passbookGenerator: (_) =>
              Future.error(StateError('PDF generation failed')),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Share passbook'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Passbook share failed:'), findsOneWidget);
  });
}

Future<void> _createKitties(AppDatabase database) async {
  await KittyRepository(database).save(
    KittyRecord(
      id: 'kitty-other',
      name: 'Other Kitty',
      mode: KittyMode.luckyDraw,
      installmentPaise: 100000,
      cycleCount: 1,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime.utc(2026, 1, 1),
      graceDays: 0,
      createdAt: DateTime.utc(2026, 1, 1),
    ),
  );
  await KittyRepository(database).save(
    KittyRecord(
      id: 'kitty-selected',
      name: 'Selected Kitty',
      mode: KittyMode.luckyDraw,
      installmentPaise: 100000,
      cycleCount: 1,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime.utc(2026, 1, 1),
      graceDays: 0,
      createdAt: DateTime.utc(2026, 1, 1),
    ),
  );
}
