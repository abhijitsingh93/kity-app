import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/platform/device_integrations.dart';
import '../backup/accounting_export_service.dart';
import '../backup/backup_service.dart';
import '../backup/profile_export_action.dart';
import '../backup/profile_export_service.dart';
import 'audit_page.dart';
import '../reminders/reminder_pages.dart';
import '../reminders/statement_pages.dart';

typedef AccountingFileSaver = Future<Uri?> Function({
  required String fileName,
  required Uint8List bytes,
  required String mimeType,
});
typedef AccountingCsvGenerator = Future<Uint8List> Function(String kittyId);
typedef AccountingWorkbookGenerator = Future<Uint8List> Function(
  String kittyId,
);
typedef BackupFileSaver = Future<Uri?> Function({
  required String fileName,
  required Uint8List bytes,
  required String mimeType,
});
typedef BackupFilePicker = Future<List<PlatformFile>> Function();

class SecuritySettingsPage extends StatefulWidget {
  const SecuritySettingsPage({
    required this.database,
    this.accountingFileSaver,
    this.accountingCsvGenerator,
    this.accountingWorkbookGenerator,
    this.backupFileSaver,
    this.backupFilePicker,
    this.onBackupRestored,
    super.key,
  });

  final AppDatabase database;
  final AccountingFileSaver? accountingFileSaver;
  final AccountingCsvGenerator? accountingCsvGenerator;
  final AccountingWorkbookGenerator? accountingWorkbookGenerator;
  final BackupFileSaver? backupFileSaver;
  final BackupFilePicker? backupFilePicker;
  final VoidCallback? onBackupRestored;

  @override
  State<SecuritySettingsPage> createState() => _SecuritySettingsPageState();
}

class _SecuritySettingsPageState extends State<SecuritySettingsPage> {
  final _secretController = TextEditingController();
  String? _message;
  bool _accountingBusy = false;

  Future<void> _exportBackup() async {
    if (_secretController.text.isEmpty) {
      setState(() => _message = 'Enter a backup secret.');
      return;
    }
    try {
      final bytes = await EncryptedBackupService(widget.database)
          .exportBackup(_secretController.text);
      final saved =
          await (widget.backupFileSaver?.call(
                fileName: 'kitty-manager-backup.kmb',
                bytes: bytes,
                mimeType: 'application/octet-stream',
              ) ??
              DeviceFileGateway().save(
                fileName: 'kitty-manager-backup.kmb',
                bytes: bytes,
                mimeType: 'application/octet-stream',
              ));
      if (!mounted) return;
      setState(
        () => _message = saved == null
            ? 'Backup export cancelled.'
            : 'Encrypted backup exported.',
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _message = 'Backup export failed: $error');
    }
  }

  Future<void> _exportAccounting() async {
    if (_accountingBusy) return;
    setState(() => _accountingBusy = true);
    try {
      final kitty = await _selectAccountingKitty();
      if (kitty == null) {
        if (!mounted) return;
        _showAccountingResult('Accounting export cancelled.');
        return;
      }
      final kittyName = _sanitizeFileName(kitty.name);
      final bytes =
          await (widget.accountingCsvGenerator?.call(kitty.id) ??
              AccountingExportService(
                widget.database,
                DocumentFactory(),
              ).createCsvSnapshot(kitty.id));
      final saved =
          await (widget.accountingFileSaver?.call(
                fileName: 'accounting-$kittyName.csv',
                bytes: bytes,
                mimeType: 'text/csv',
              ) ??
              DeviceFileGateway().save(
                fileName: 'accounting-$kittyName.csv',
                bytes: bytes,
                mimeType: 'text/csv',
              ));
      if (!mounted) return;
      _showAccountingResult(
        saved == null
            ? 'Accounting export cancelled.'
            : 'Accounting CSV exported.',
      );
    } catch (error) {
      if (!mounted) return;
      _showAccountingResult('Accounting export failed: $error');
    } finally {
      if (mounted) setState(() => _accountingBusy = false);
    }
  }

  Future<void> _exportAccountingWorkbook() async {
    if (_accountingBusy) return;
    setState(() => _accountingBusy = true);
    try {
      final kitty = await _selectAccountingKitty();
      if (kitty == null) {
        if (!mounted) return;
        _showAccountingResult('Workbook export cancelled.');
        return;
      }
      final kittyName = _sanitizeFileName(kitty.name);
      final bytes =
          await (widget.accountingWorkbookGenerator?.call(kitty.id) ??
              AccountingExportService(
                widget.database,
                DocumentFactory(),
              ).createWorkbook(kitty.id));
      final saved =
          await (widget.accountingFileSaver?.call(
                fileName: 'accounting-$kittyName.xlsx',
                bytes: bytes,
                mimeType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
              ) ??
              DeviceFileGateway().save(
                fileName: 'accounting-$kittyName.xlsx',
                bytes: bytes,
                mimeType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
              ));
      if (!mounted) return;
      _showAccountingResult(
        saved == null
            ? 'Workbook export cancelled.'
            : 'Accounting workbook exported.',
      );
    } catch (error) {
      if (!mounted) return;
      _showAccountingResult('Workbook export failed: $error');
    } finally {
      if (mounted) setState(() => _accountingBusy = false);
    }
  }

  Future<Kitty?> _selectAccountingKitty() async {
    final kitties = await widget.database.select(widget.database.kitties).get();
    if (!mounted) return null;
    if (kitties.isEmpty) {
      _showAccountingResult(
        'Create a kitty before exporting accounting records.',
      );
      return null;
    }
    if (kitties.length == 1) return kitties.single;
    return showDialog<Kitty>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: const Text('Select kitty'),
        children: [
          for (final kitty in kitties)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(dialogContext, kitty),
              child: Text(kitty.name),
            ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  String _sanitizeFileName(String value) =>
      value.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');

  void _showAccountingResult(String message) {
    if (!mounted) return;
    setState(() => _message = message);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _exportBulkProfiles({
    required bool members,
    required ProfileExportFormat format,
  }) async {
    final service = ProfileExportService(widget.database, DocumentFactory());
    final outcome = await ProfileExportAction().export(
      context: context,
      format: format,
      fileName: members ? 'all-member-profiles' : 'all-kitty-profiles',
      successMessage: members
          ? 'Member profiles exported.'
          : 'Kitty profiles exported.',
      generate: (selected) => switch ((members, selected)) {
        (true, ProfileExportFormat.pdf) => service.createMemberPdf(),
        (true, ProfileExportFormat.excel) => service.createMemberWorkbook(),
        (false, ProfileExportFormat.pdf) => service.createKittyPdf(),
        (false, ProfileExportFormat.excel) => service.createKittyWorkbook(),
      },
    );
    if (!mounted) return;
    setState(() => _message = outcome.message);
  }

  Future<void> _restoreBackup() async {
    if (_secretController.text.isEmpty) {
      setState(() => _message = 'Enter the backup secret.');
      return;
    }
    final picked =
        await (widget.backupFilePicker?.call() ??
            FilePicker.pickFiles(
              type: FileType.custom,
              allowedExtensions: ['kmb'],
            ));
    if (picked.isEmpty) return;
    try {
      final file = picked.single;
      final bytes = await file.readAsBytes();
      final service = EncryptedBackupService(widget.database);
      final backup = await service.validate(
        Uint8List.fromList(bytes),
        _secretController.text,
      );
      if (!mounted) return;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Replace local data?'),
          content: const Text(
            'Restore will replace the current local database after successful validation.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Restore'),
            ),
          ],
        ),
      );
      if (confirmed == true) {
        await service.restoreConfirmed(backup);
        if (!mounted) return;
        widget.onBackupRestored?.call();
        setState(() => _message = 'Backup restored successfully.');
      }
    } on FormatException catch (error) {
      if (!mounted) return;
      setState(() => _message = error.message);
    } catch (error) {
      if (!mounted) return;
      setState(() => _message = 'Restore failed: $error');
    }
  }

  @override
  void dispose() {
    _secretController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy and data')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Data',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Text(
            'Encrypted backup',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          TextField(
            controller: _secretController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Backup secret'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: _exportBackup,
            child: const Text('Export encrypted backup'),
          ),
          OutlinedButton(
            onPressed: _restoreBackup,
            child: const Text('Restore encrypted backup'),
          ),
          const SizedBox(height: 12),
          const Text(
            'Accounting reports',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          OutlinedButton(
            onPressed: _accountingBusy ? null : _exportAccounting,
            child: Text(
              _accountingBusy
                  ? 'Preparing accounting export...'
                  : 'Export selected kitty accounting CSV',
            ),
          ),
          OutlinedButton(
            onPressed: _accountingBusy ? null : _exportAccountingWorkbook,
            child: Text(
              _accountingBusy
                  ? 'Preparing accounting export...'
                  : 'Export selected kitty accounting workbook',
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Reports',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Text(
            'Profile exports',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          Text(
            'Member exports include private profile fields. Kitty exports include configuration, roster, and scheduled cycles.',
          ),
          OutlinedButton(
            onPressed: () => _exportBulkProfiles(
              members: true,
              format: ProfileExportFormat.pdf,
            ),
            child: const Text('Export all member profiles as PDF'),
          ),
          OutlinedButton(
            onPressed: () => _exportBulkProfiles(
              members: true,
              format: ProfileExportFormat.excel,
            ),
            child: const Text('Export all member profiles as Excel'),
          ),
          OutlinedButton(
            onPressed: () => _exportBulkProfiles(
              members: false,
              format: ProfileExportFormat.pdf,
            ),
            child: const Text('Export all kitty profiles as PDF'),
          ),
          OutlinedButton(
            onPressed: () => _exportBulkProfiles(
              members: false,
              format: ProfileExportFormat.excel,
            ),
            child: const Text('Export all kitty profiles as Excel'),
          ),
          const SizedBox(height: 20),
          const Text(
            'Tools and activity',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          OutlinedButton(
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute(builder: (_) => const ReminderPreviewPage()),
            ),
            child: const Text('Preview localized reminder'),
          ),
          OutlinedButton(
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (_) => StatementPage(database: widget.database),
              ),
            ),
            child: const Text('Generate member passbook'),
          ),
          OutlinedButton(
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (_) => AuditHistoryPage(database: widget.database),
              ),
            ),
            child: const Text('Review audit history'),
          ),
          if (_message != null) ...[
            const SizedBox(height: 12),
            Text(_message!),
          ],
        ],
      ),
    );
  }
}
