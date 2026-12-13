import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/features/backup/profile_export_action.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('format chooser saves a sanitized PDF filename', (tester) async {
    ProfileExportOutcome? outcome;
    ProfileExportFormat? generatedFormat;
    String? savedFileName;
    final action = ProfileExportAction(
      saveFile: ({required fileName, required bytes, required mimeType}) async {
        savedFileName = fileName;
        return Uri.file('/tmp/profile.pdf');
      },
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                outcome = await action.export(
                  context: context,
                  fileName: 'member-Asha Singh',
                  successMessage: 'Member profile exported.',
                  generate: (format) {
                    generatedFormat = format;
                    return Future.value(Uint8List.fromList([1, 2, 3]));
                  },
                );
              },
              child: const Text('Export'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('PDF'));
    await tester.pumpAndSettle();

    expect(outcome?.kind, ProfileExportOutcomeKind.saved);
    expect(generatedFormat, ProfileExportFormat.pdf);
    expect(savedFileName, 'member-Asha_Singh.pdf');
  });

  testWidgets('format cancellation does not save', (tester) async {
    var saveCalled = false;
    ProfileExportOutcome? outcome;
    final action = ProfileExportAction(
      saveFile: ({required fileName, required bytes, required mimeType}) async {
        saveCalled = true;
        return Uri.file('/tmp/profile.pdf');
      },
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                outcome = await action.export(
                  context: context,
                  fileName: 'member-profile',
                  successMessage: 'Member profile exported.',
                  generate: (_) => Future.value(Uint8List.fromList([1, 2, 3])),
                );
              },
              child: const Text('Export'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(outcome?.kind, ProfileExportOutcomeKind.cancelled);
    expect(saveCalled, isFalse);
  });
}
