import 'package:material_ui/material_ui.dart';

import 'financial_correction.dart';

typedef ConfirmFinancialCorrection = Future<void> Function(String reason);

Future<bool> showFinancialCorrectionDialog({
  required BuildContext context,
  required String title,
  required FinancialCorrectionPreview preview,
  required ConfirmFinancialCorrection confirm,
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => _FinancialCorrectionDialog(
      title: title,
      preview: preview,
      confirm: confirm,
    ),
  ).then((value) => value == true);
}

class _FinancialCorrectionDialog extends StatefulWidget {
  const _FinancialCorrectionDialog({
    required this.title,
    required this.preview,
    required this.confirm,
  });

  final String title;
  final FinancialCorrectionPreview preview;
  final ConfirmFinancialCorrection confirm;

  @override
  State<_FinancialCorrectionDialog> createState() =>
      _FinancialCorrectionDialogState();
}

class _FinancialCorrectionDialogState
    extends State<_FinancialCorrectionDialog> {
  final _reasonController = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    if (_reasonController.text.trim().isEmpty) {
      setState(() => _error = 'Enter a reason for this correction.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.confirm(_reasonController.text.trim());
      if (mounted) Navigator.pop(context, true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = error.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final preview = widget.preview;
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (preview.isBlocked)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    preview.blockedReason!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Text('Original', style: Theme.of(context).textTheme.titleSmall),
              Text(
                preview.original.entries
                    .map((entry) => '${entry.key}: ${entry.value}')
                    .join('\n'),
              ),
              const SizedBox(height: 12),
              Text('Corrected', style: Theme.of(context).textTheme.titleSmall),
              Text(
                preview.corrected.entries.isEmpty
                    ? 'Enter the corrected values below.'
                    : preview.corrected.entries
                          .map((entry) => '${entry.key}: ${entry.value}')
                          .join('\n'),
              ),
              const SizedBox(height: 12),
              Text('Affected', style: Theme.of(context).textTheme.titleSmall),
              Text(preview.affectedEntities.join('\n')),
              const SizedBox(height: 12),
              TextField(
                controller: _reasonController,
                enabled: !preview.isBlocked && !_saving,
                decoration: const InputDecoration(
                  labelText: 'Correction reason',
                  border: OutlineInputBorder(),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: preview.isBlocked || _saving ? null : _confirm,
          child: Text(_saving ? 'Saving...' : 'Confirm correction'),
        ),
      ],
    );
  }
}
