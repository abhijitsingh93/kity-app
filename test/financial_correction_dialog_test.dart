import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/features/corrections/financial_correction.dart';
import 'package:kitty_manager/features/corrections/financial_correction_dialog.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('correction dialog cancels without confirming', (tester) async {
    var confirmed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: ElevatedButton(
              onPressed: () => showFinancialCorrectionDialog(
                context: context,
                title: 'Correct payment',
                preview: const FinancialCorrectionPreview(
                  original: {'amountPaise': 1000},
                  corrected: {'amountPaise': 1200},
                  affectedEntities: ['payment:1', 'due:1'],
                ),
                confirm: (_) async => confirmed = true,
              ),
              child: const Text('Open correction'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open correction'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(confirmed, isFalse);
  });

  testWidgets('correction dialog requires a reason and confirms', (
    tester,
  ) async {
    String? confirmedReason;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: ElevatedButton(
              onPressed: () => showFinancialCorrectionDialog(
                context: context,
                title: 'Correct payout',
                preview: const FinancialCorrectionPreview(
                  original: {'amountPaise': 1000},
                  corrected: {'amountPaise': 900},
                  affectedEntities: ['payout:1', 'cycle:1'],
                ),
                confirm: (reason) async => confirmedReason = reason,
              ),
              child: const Text('Open payout correction'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open payout correction'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm correction'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a reason for this correction.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Incorrect payout amount');
    await tester.tap(find.text('Confirm correction'));
    await tester.pumpAndSettle();

    expect(confirmedReason, 'Incorrect payout amount');
  });

  testWidgets('blocked correction disables confirmation', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: ElevatedButton(
              onPressed: () => showFinancialCorrectionDialog(
                context: context,
                title: 'Blocked correction',
                preview: const FinancialCorrectionPreview(
                  original: {'amountPaise': 1000},
                  corrected: {'amountPaise': 1200},
                  affectedEntities: ['cycle:1'],
                  blockedReason: 'A payout has already been disbursed.',
                ),
                confirm: (_) async {},
              ),
              child: const Text('Open blocked correction'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open blocked correction'));
    await tester.pumpAndSettle();
    expect(find.text('A payout has already been disbursed.'), findsOneWidget);
    final confirmButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Confirm correction'),
    );
    expect(confirmButton.onPressed, isNull);
  });
}
