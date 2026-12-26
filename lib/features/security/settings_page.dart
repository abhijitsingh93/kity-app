import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/platform/device_integrations.dart';
import '../backup/accounting_export_service.dart';
import '../backup/backup_service.dart';
import '../backup/profile_export_action.dart';
import '../backup/profile_export_service.dart';
import 'app_lock_service.dart';
import 'audit_page.dart';
import '../reminders/reminder_pages.dart';
import '../reminders/statement_pages.dart';

class SecuritySettingsPage extends StatefulWidget {
  const SecuritySettingsPage({required this.database, super.key});

  final AppDatabase database;

  @override
  State<SecuritySettingsPage> createState() => _SecuritySettingsPageState();
}

class _SecuritySettingsPageState extends State<SecuritySettingsPage> {
  final _pinController = TextEditingController();
  final _secretController = TextEditingController();
  String? _message;
  bool _enabled = false;

  late final AppLockService _lock;

  @override
  void initState() {
    super.initState();
    _lock = AppLockService(
      secretStore: DeviceSecretStore(),
      biometricGateway: LocalBiometricGateway(),
    );
    _refresh();
  }

  Future<void> _refresh() async {
    try {
      final enabled = await _lock.isEnabled();
      if (mounted) setState(() => _enabled = enabled);
    } catch (_) {
      if (mounted) setState(() => _enabled = false);
    }
  }

  Future<void> _configurePin() async {
    try {
      await _lock.configurePin(_pinController.text);
      if (!mounted) return;
      _pinController.clear();
      await _refresh();
      if (!mounted) return;
      setState(() => _message = 'App PIN configured.');
    } on ArgumentError catch (error) {
      if (!mounted) return;
      setState(() => _message = error.message.toString());
    }
  }

  Future<void> _exportBackup() async {
    if (_secretController.text.isEmpty) {
      setState(() => _message = 'Enter a backup secret.');
      return;
    }
    try {
      final bytes = await EncryptedBackupService(widget.database)
          .exportBackup(_secretController.text);
      final saved = await FilePicker.saveFile(
        fileName: 'kitty-manager-backup.kmb',
        bytes: bytes,
        mimeType: 'application/octet-stream',
      );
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
    final kitties = await widget.database.select(widget.database.kitties).get();
    if (kitties.isEmpty) {
      if (!mounted) return;
      setState(
        () => _message = 'Create a kitty before exporting accounting records.',
      );
      return;
    }
    try {
      final kittyName = kitties.first.name.replaceAll(
        RegExp(r'[^A-Za-z0-9_-]'),
        '_',
      );
      final bytes = await AccountingExportService(
        widget.database,
        DocumentFactory(),
      ).createCsvSnapshot(kitties.first.id);
      final saved = await FilePicker.saveFile(
        fileName: 'accounting-$kittyName.csv',
        bytes: bytes,
        mimeType: 'text/csv',
      );
      if (!mounted) return;
      setState(
        () => _message = saved == null
            ? 'Accounting export cancelled.'
            : 'Accounting CSV exported.',
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _message = 'Accounting export failed: $error');
    }
  }

  Future<void> _exportAccountingWorkbook() async {
    final kitties = await widget.database.select(widget.database.kitties).get();
    if (kitties.isEmpty) {
      if (!mounted) return;
      setState(
        () => _message = 'Create a kitty before exporting accounting records.',
      );
      return;
    }

    try {
      final kittyName = kitties.first.name.replaceAll(
        RegExp(r'[^A-Za-z0-9_-]'),
        '_',
      );
      final bytes = await AccountingExportService(
        widget.database,
        DocumentFactory(),
      ).createWorkbook(kitties.first.id);
      final saved = await FilePicker.saveFile(
        fileName: 'accounting-$kittyName.xlsx',
        bytes: bytes,
        mimeType:
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      );
      if (!mounted) return;
      setState(
        () => _message = saved == null
            ? 'Workbook export cancelled.'
            : 'Accounting workbook exported.',
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _message = 'Workbook export failed: $error');
    }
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
    final picked = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['kmb'],
    );
    if (picked.isEmpty || picked.single.path == null) return;
    try {
      final service = EncryptedBackupService(widget.database);
      final backup = await service.validate(
        await File(picked.single.path!).readAsBytes(),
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
    _pinController.dispose();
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
            'App lock',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(_enabled ? 'PIN lock is enabled.' : 'PIN lock is disabled.'),
          TextField(
            controller: _pinController,
            obscureText: true,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'New 4–8 digit PIN'),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: _configurePin,
            child: const Text('Configure PIN'),
          ),
          if (_enabled)
            OutlinedButton(
              onPressed: () async {
                await _lock.disable();
                await _refresh();
                if (!mounted) return;
                setState(() => _message = 'App PIN disabled.');
              },
              child: const Text('Disable PIN'),
            ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 12),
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
            onPressed: _exportAccounting,
            child: const Text('Export selected kitty accounting CSV'),
          ),
          OutlinedButton(
            onPressed: _exportAccountingWorkbook,
            child: const Text('Export selected kitty accounting workbook'),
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
