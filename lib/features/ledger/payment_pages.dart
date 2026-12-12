import 'package:material_ui/material_ui.dart';

import '../../core/domain/money.dart';
import 'payment_repository.dart';

class LedgerPage extends StatefulWidget {
  const LedgerPage({required this.repository, super.key});

  final PaymentRepository repository;

  @override
  State<LedgerPage> createState() => _LedgerPageState();
}

class _LedgerPageState extends State<LedgerPage> {
  late Future<List<LedgerDueRow>> _dues;
  DueStatus? _selectedStatus;

  @override
  void initState() {
    super.initState();
    _dues = widget.repository.getDues();
  }

  Future<void> _recordPayment(LedgerDueRow due) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) =>
          _PaymentDialog(repository: widget.repository, due: due),
    );
    if (saved == true && mounted) {
      setState(() {
        _dues = widget.repository.getDues();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<LedgerDueRow>>(
      future: _dues,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text('Could not load ledger: ${snapshot.error}'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final dues = snapshot.data!;
        final filteredDues = _selectedStatus == null
            ? dues
            : dues.where((due) => due.status == _selectedStatus).toList();
        if (dues.isEmpty) {
          return const Center(
            child: Text('Enroll a slot to create installment dues.'),
          );
        }
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Text(
              'Installment ledger',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                _statusFilter(label: 'All', status: null),
                for (final status in DueStatus.values)
                  _statusFilter(label: status.label, status: status),
              ],
            ),
            const SizedBox(height: 8),
            if (filteredDues.isEmpty)
              const Center(child: Text('No dues match this filter.')),
            for (final due in filteredDues) _dueCard(context, due),
          ],
        );
      },
    );
  }

  Widget _statusFilter({required String label, required DueStatus? status}) {
    return ChoiceChip(
      label: Text(label),
      selected: _selectedStatus == status,
      onSelected: (_) => setState(() => _selectedStatus = status),
    );
  }

  Widget _dueCard(BuildContext context, LedgerDueRow row) {
    final outstanding = row.outstandingPaise;
    final fullyPaid = outstanding == 0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${row.kittyName} · Cycle ${row.cycleNumber}',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text('${row.memberName} · Slot ${row.slotNumber}'),
            Text('Due ${_formatDate(row.dueDate)}'),
            const SizedBox(height: 8),
            Text(
              'Paid ${Money.fromPaise(row.amountPaidPaise).format()} of '
              '${Money.fromPaise(row.installmentAfterCreditPaise).format()}',
            ),
            if (row.due.dividendCreditPaise > 0)
              Text(
                'Auction dividend credit '
                '${Money.fromPaise(row.due.dividendCreditPaise).format()}',
              ),
            if (row.due.penaltyPaise > 0)
              Text(
                'Late fee ${Money.fromPaise(row.due.penaltyPaise).format()}',
              ),
            Align(
              alignment: Alignment.centerRight,
              child: Chip(label: Text(row.status.label)),
            ),
            if (fullyPaid)
              const SizedBox.shrink()
            else
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.tonal(
                  onPressed: () => _recordPayment(row),
                  child: Text(
                    'Record payment · ${Money.fromPaise(outstanding).format()} due',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PaymentDialog extends StatefulWidget {
  const _PaymentDialog({required this.repository, required this.due});

  final PaymentRepository repository;
  final LedgerDueRow due;

  @override
  State<_PaymentDialog> createState() => _PaymentDialogState();
}

class _PaymentDialogState extends State<_PaymentDialog> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _referenceController = TextEditingController();
  final _notesController = TextEditingController();
  PaymentMode _mode = PaymentMode.cash;
  DateTime _paidAt = DateTime.now();
  String? _error;

  @override
  void dispose() {
    _amountController.dispose();
    _referenceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final amountPaise = _parseRupees(_amountController.text);
    if (amountPaise == null || amountPaise <= 0) return;
    try {
      await widget.repository.recordPayment(
        dueId: widget.due.due.id,
        amountPaise: amountPaise,
        paidAt: _paidAt,
        mode: _mode,
        reference: _referenceController.text,
        notes: _notesController.text,
      );
      if (mounted) Navigator.of(context).pop(true);
    } on ArgumentError catch (error) {
      setState(() => _error = error.message.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Payment · ${widget.due.memberName}'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${widget.due.kittyName} · Cycle ${widget.due.cycleNumber}\n'
                  'Due ${Money.fromPaise(widget.due.outstandingPaise).format()}',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _amountController,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Amount in rupees',
                  prefixText: '₹ ',
                ),
                validator: (value) {
                  final amount = _parseRupees(value ?? '');
                  if (amount == null || amount <= 0) {
                    return 'Enter a valid amount greater than zero.';
                  }
                  if (amount > widget.due.outstandingPaise) {
                    return 'Amount exceeds this due\'s outstanding balance.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<PaymentMode>(
                initialValue: _mode,
                decoration: const InputDecoration(labelText: 'Payment mode'),
                items: [
                  for (final mode in PaymentMode.values)
                    DropdownMenuItem(value: mode, child: Text(mode.label)),
                ],
                onChanged: (mode) {
                  if (mode != null) setState(() => _mode = mode);
                },
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _referenceController,
                decoration: const InputDecoration(
                  labelText: 'Reference (optional)',
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(labelText: 'Note (optional)'),
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: _chooseDate,
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text('Paid ${_formatDate(_paidAt)}'),
              ),
              if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save payment')),
      ],
    );
  }

  Future<void> _chooseDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _paidAt,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 10),
    );
    if (date != null) setState(() => _paidAt = date);
  }
}

int? _parseRupees(String text) {
  final normalized = text.trim();
  if (!RegExp(r'^\d+(?:\.\d{1,2})?$').hasMatch(normalized)) return null;
  final parts = normalized.split('.');
  final rupees = int.tryParse(parts[0]);
  final paise = parts.length == 1 ? 0 : int.tryParse(parts[1].padRight(2, '0'));
  if (rupees == null || paise == null) return null;
  return rupees * 100 + paise;
}

String _formatDate(DateTime date) {
  final local = date.toLocal();
  return '${local.day.toString().padLeft(2, '0')}/'
      '${local.month.toString().padLeft(2, '0')}/${local.year}';
}
