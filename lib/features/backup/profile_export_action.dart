import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../core/platform/device_integrations.dart';

enum ProfileExportFormat { pdf, excel }

enum ProfileExportOutcomeKind { saved, cancelled, failed }

typedef ProfileFileSaver = Future<Uri?> Function({
  required String fileName,
  required Uint8List bytes,
  required String mimeType,
});

class ProfileExportOutcome {
  const ProfileExportOutcome({required this.kind, required this.message});

  final ProfileExportOutcomeKind kind;
  final String message;
}

class ProfileExportAction {
  ProfileExportAction({ProfileFileSaver? saveFile})
    : _saveFile = saveFile ?? DeviceFileGateway().save;

  final ProfileFileSaver _saveFile;

  Future<ProfileExportOutcome> export({
    required BuildContext context,
    required String fileName,
    required String successMessage,
    required Future<Uint8List> Function(ProfileExportFormat format) generate,
    ProfileExportFormat? format,
  }) async {
    final selected = format ?? await _chooseFormat(context);
    if (selected == null) {
      return const ProfileExportOutcome(
        kind: ProfileExportOutcomeKind.cancelled,
        message: 'Profile export cancelled.',
      );
    }
    try {
      final bytes = await generate(selected);
      final saved = await _saveFile(
        fileName: '${_sanitize(fileName)}.${selected.extension}',
        bytes: bytes,
        mimeType: selected.mimeType,
      );
      return saved == null
          ? const ProfileExportOutcome(
              kind: ProfileExportOutcomeKind.cancelled,
              message: 'Profile export destination cancelled.',
            )
          : ProfileExportOutcome(
              kind: ProfileExportOutcomeKind.saved,
              message: successMessage,
            );
    } catch (error) {
      final detail = error is StateError ? error.message : error.toString();
      return ProfileExportOutcome(
        kind: ProfileExportOutcomeKind.failed,
        message: 'Profile export failed: $detail',
      );
    }
  }

  Future<ProfileExportFormat?> _chooseFormat(BuildContext context) {
    return showDialog<ProfileExportFormat>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Choose export format'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, ProfileExportFormat.pdf),
            child: const Text('PDF'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, ProfileExportFormat.excel),
            child: const Text('Excel workbook'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  String _sanitize(String value) =>
      value.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
}

extension on ProfileExportFormat {
  String get extension => switch (this) {
    ProfileExportFormat.pdf => 'pdf',
    ProfileExportFormat.excel => 'xlsx',
  };

  String get mimeType => switch (this) {
    ProfileExportFormat.pdf => 'application/pdf',
    ProfileExportFormat.excel =>
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  };
}
