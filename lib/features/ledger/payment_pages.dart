import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/money.dart';
import '../../core/ui/semantic_colors.dart';
import '../kitties/kitty_model.dart';
import '../kitties/kitty_repository.dart';
import '../members/enrollment_repository.dart';
import 'payment_repository.dart';

class LedgerPage extends StatefulWidget {
  const LedgerPage({
    required this.repository,
    this.kittyRepository,
    this.enrollmentRepository,
    this.kittyId,
    this.memberId,
    this.cycleNumber,
    this.initialStatus,
    this.refreshPenalties = true,
    super.key,
  }) : assert(
         (kittyRepository == null) == (enrollmentRepository == null),
         'Provide both filter repositories or neither.',
       );

  final PaymentRepository repository;
  final KittyRepository? kittyRepository;
  final EnrollmentRepository? enrollmentRepository;
  final String? kittyId;
  final String? memberId;
  final int? cycleNumber;
  final DueStatus? initialStatus;
  final bool refreshPenalties;

  @override
  State<LedgerPage> createState() => _LedgerPageState();
}

class _LedgerPageState extends State<LedgerPage> {
  late Future<List<LedgerDueRow>> _dues;
  late final Future<List<KittyRecord>>? _kitties;
  Future<List<KittySlotHolderDetails>>? _memberOptions;
  String? _selectedKittyId;
  String? _selectedMemberId;
  DueStatus? _selectedStatus;

  bool get _showsEnrollmentFilters =>
      widget.kittyId == null &&
      widget.memberId == null &&
      widget.cycleNumber == null &&
      widget.kittyRepository != null &&
      widget.enrollmentRepository != null;

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.initialStatus;
    _kitties = _showsEnrollmentFilters
        ? widget.kittyRepository!.getAll()
        : null;
    _dues = _loadDues();
  }

  Future<List<LedgerDueRow>> _loadDues() {
    return widget.repository.getDues(
      kittyId: _showsEnrollmentFilters ? _selectedKittyId : widget.kittyId,
      memberId: _showsEnrollmentFilters ? _selectedMemberId : widget.memberId,
      refreshPenalties: widget.refreshPenalties,
    );
  }

  Future<void> _recordPayment(LedgerDueRow due) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) =>
          _PaymentDialog(repository: widget.repository, due: due),
    );
    if (saved == true && mounted) {
      setState(() {
        _dues = _loadDues();
      });
    }
  }

  Future<void> _managePayments(LedgerDueRow due) async {
    final payments = await widget.repository.getPaymentsForDue(due.due.id);
    if (!mounted) return;
    if (payments.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No payments are available to correct.')),
      );
      return;
    }
    final selected = await showDialog<Payment>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Select payment to correct'),
        children: [
          for (final payment in payments)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, payment),
              child: Text(
                '${Money.fromPaise(payment.amountPaise).format()} · '
                '${PaymentMode.values.singleWhere((mode) => mode.name == payment.paymentMode).label}',
              ),
            ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
    if (selected == null || !mounted) return;
    await showDialog<bool>(
      context: context,
      builder: (context) => _PaymentCorrectionDialog(
        repository: widget.repository,
        due: due,
        payment: selected,
      ),
    );
    if (mounted) setState(() => _dues = _loadDues());
  }

  void _selectKitty(String? kittyId) {
    setState(() {
      _selectedKittyId = kittyId;
      _selectedMemberId = null;
      _memberOptions = kittyId == null
          ? null
          : widget.enrollmentRepository!.getSlotHoldersForKitty(kittyId);
      _dues = _loadDues();
    });
  }

  void _selectMember(String? memberId) {
    setState(() {
      _selectedMemberId = memberId;
      _dues = _loadDues();
    });
  }

  Widget _kittyFilter() {
    return FutureBuilder<List<KittyRecord>>(
      future: _kitties,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Could not load kitty filters: ${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const LinearProgressIndicator();
        }
        return DropdownButtonFormField<String?>(
          key: const ValueKey('ledger-kitty-filter'),
          initialValue: _selectedKittyId,
          decoration: const InputDecoration(
            labelText: 'Kitty',
            border: OutlineInputBorder(),
          ),
          items: [
            const DropdownMenuItem<String?>(
              value: null,
              child: Text('All kitties'),
            ),
            for (final kitty in snapshot.data!)
              DropdownMenuItem<String?>(
                value: kitty.id,
                child: Text(kitty.name),
              ),
          ],
          onChanged: _selectKitty,
        );
      },
    );
  }

  Widget _memberFilter() {
    return FutureBuilder<List<KittySlotHolderDetails>>(
      key: ValueKey(_selectedKittyId),
      future: _memberOptions,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Could not load kitty members: ${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const LinearProgressIndicator();
        }
        final membersById = <String, KittySlotHolderDetails>{};
        for (final holder in snapshot.data!) {
          membersById.putIfAbsent(holder.memberId, () => holder);
        }
        final members = membersById.values.toList()
          ..sort(
            (left, right) => left.memberName.toLowerCase().compareTo(
              right.memberName.toLowerCase(),
            ),
          );
        return DropdownButtonFormField<String?>(
          key: const ValueKey('ledger-member-filter'),
          initialValue: _selectedMemberId,
          decoration: const InputDecoration(
            labelText: 'Member',
            border: OutlineInputBorder(),
          ),
          items: [
            const DropdownMenuItem<String?>(
              value: null,
              child: Text('All members'),
            ),
            for (final member in members)
              DropdownMenuItem<String?>(
                value: member.memberId,
                child: Text(member.memberName),
              ),
          ],
          onChanged: _selectMember,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<LedgerDueRow>>(
      future: _dues,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    'Could not load ledger: ${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => setState(() => _dues = _loadDues()),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final dues = snapshot.data!;
        final filteredDues = dues
            .where(
              (due) =>
                  (_selectedStatus == null || due.status == _selectedStatus) &&
                  (widget.cycleNumber == null ||
                      due.cycleNumber == widget.cycleNumber),
            )
            .toList();
        final statusCount = <DueStatus, int>{
          for (final status in DueStatus.values)
            status: dues.where((due) => due.status == status).length,
        };
        final header = <Widget>[
          Text(
            'Installment ledger',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          if (_showsEnrollmentFilters) ...[
            _kittyFilter(),
            if (_selectedKittyId != null) ...[
              const SizedBox(height: 12),
              _memberFilter(),
            ],
            const SizedBox(height: 12),
          ],
          Wrap(
            spacing: 8,
            children: [
              _statusFilter(label: 'All · ${dues.length}', status: null),
              for (final status in DueStatus.values)
                _statusFilter(
                  label: '${status.label} · ${statusCount[status] ?? 0}',
                  status: status,
                ),
            ],
          ),
          if (_selectedStatus != null ||
              _selectedKittyId != null ||
              _selectedMemberId != null)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => setState(() {
                  _selectedStatus = null;
                  _selectedKittyId = null;
                  _selectedMemberId = null;
                  _memberOptions = null;
                  _dues = _loadDues();
                }),
                icon: const Icon(Icons.clear),
                label: const Text('Clear filters'),
              ),
            ),
          const SizedBox(height: 8),
        ];
        final isUnfiltered = _showsEnrollmentFilters
            ? _selectedKittyId == null && _selectedMemberId == null
            : widget.kittyId == null && widget.memberId == null;
        final emptyMessage = filteredDues.isNotEmpty
            ? null
            : dues.isEmpty
            ? isUnfiltered
                  ? 'Enroll a slot to create installment dues.'
                  : 'No installment dues match this context.'
            : 'No dues match this filter.';
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          itemCount:
              header.length + (emptyMessage == null ? filteredDues.length : 1),
          itemBuilder: (context, index) {
            if (index < header.length) {
              return header[index];
            }
            if (emptyMessage != null) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 48),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.receipt_long_outlined, size: 48),
                      const SizedBox(height: 12),
                      Text(emptyMessage, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              );
            }
            return _dueCard(context, filteredDues[index - header.length]);
          },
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
            if (!fullyPaid) ...[
              const SizedBox(height: 8),
              Text(
                '${Money.fromPaise(outstanding).format()} outstanding',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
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
              child: SemanticStatusChip(
                status: switch (row.status) {
                  DueStatus.paid => SemanticStatus.completed,
                  DueStatus.partial => SemanticStatus.pending,
                  DueStatus.overdue => SemanticStatus.blocked,
                  DueStatus.pending => SemanticStatus.pending,
                },
                label: row.status.label,
              ),
            ),
            if (fullyPaid)
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton(
                  onPressed: () => _managePayments(row),
                  child: const Text('Correct payment'),
                ),
              )
            else
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                children: [
                  if (row.amountPaidPaise > 0)
                    OutlinedButton(
                      onPressed: () => _managePayments(row),
                      child: const Text('Correct payment'),
                    ),
                  FilledButton.tonal(
                    onPressed: () => _recordPayment(row),
                    child: Text(
                      'Record payment · ${Money.fromPaise(outstanding).format()} due',
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _PaymentCorrectionDialog extends StatefulWidget {
  const _PaymentCorrectionDialog({
    required this.repository,
    required this.due,
    required this.payment,
  });

  final PaymentRepository repository;
  final LedgerDueRow due;
  final Payment payment;

  @override
  State<_PaymentCorrectionDialog> createState() =>
      _PaymentCorrectionDialogState();
}

class _PaymentCorrectionDialogState extends State<_PaymentCorrectionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _reasonController = TextEditingController();
  final _referenceController = TextEditingController();
  late PaymentMode _mode;
  late DateTime _paidAt;
  bool _saving = false;
  bool _reverse = false;

  @override
  void initState() {
    super.initState();
    _amountController.text = Money.formatForInput(widget.payment.amountPaise);
    _referenceController.text = widget.payment.reference ?? '';
    _mode = PaymentMode.values.singleWhere(
      (mode) => mode.name == widget.payment.paymentMode,
      orElse: () => PaymentMode.cash,
    );
    _paidAt = DateTime.fromMillisecondsSinceEpoch(widget.payment.paidAt);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _reasonController.dispose();
    _referenceController.dispose();
    super.dispose();
  }

  Future<void> _chooseDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _paidAt,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _paidAt = picked);
  }

  Future<void> _save() async {
    if (_reasonController.text.trim().isEmpty) return;
    if (!_reverse && !_formKey.currentState!.validate()) return;
    final amount = Money.parseRupees(_amountController.text);
    if (!_reverse && amount == null) return;
    setState(() => _saving = true);
    try {
      if (_reverse) {
        await widget.repository.reversePayment(
          paymentId: widget.payment.id,
          reason: _reasonController.text.trim(),
        );
      } else {
        final preview = widget.repository.previewPaymentCorrection(
          payment: widget.payment,
          newAmountPaise: amount!,
          newPaidAt: _paidAt,
          newMode: _mode,
          newReference: _referenceController.text,
        );
        if (preview.isBlocked) {
          throw StateError(
            preview.blockedReason ?? 'This correction is blocked.',
          );
        }
        await widget.repository.correctPayment(
          paymentId: widget.payment.id,
          amountPaise: amount,
          paidAt: _paidAt,
          mode: _mode,
          reason: _reasonController.text.trim(),
          reference: _referenceController.text,
        );
      }
      if (mounted) Navigator.pop(context, true);
    } on Object catch (error) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_reverse ? 'Reverse payment' : 'Correct payment'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!_reverse) ...[
                TextFormField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Corrected amount',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => Money.parseRupees(value ?? '') == null
                      ? 'Enter a valid amount.'
                      : null,
                ),
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: _chooseDate,
                  icon: const Icon(Icons.calendar_today_outlined),
                  label: Text(
                    'Payment date ${MaterialLocalizations.of(context).formatMediumDate(_paidAt)}',
                  ),
                ),
                DropdownButtonFormField<PaymentMode>(
                  initialValue: _mode,
                  decoration: const InputDecoration(
                    labelText: 'Payment mode',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final mode in PaymentMode.values)
                      DropdownMenuItem(value: mode, child: Text(mode.label)),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => _mode = value);
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _referenceController,
                  decoration: const InputDecoration(
                    labelText: 'Reference',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
              const SizedBox(height: 10),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _reverse,
                title: const Text('Reverse this payment'),
                onChanged: (value) => setState(() => _reverse = value == true),
              ),
              TextFormField(
                controller: _reasonController,
                decoration: const InputDecoration(
                  labelText: 'Correction reason',
                  border: OutlineInputBorder(),
                ),
              ),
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
          onPressed: _saving ? null : _save,
          child: Text(_saving ? 'Saving...' : 'Confirm'),
        ),
      ],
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
