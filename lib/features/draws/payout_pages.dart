import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/domain/ids.dart';
import '../../core/domain/money.dart';
import '../kitties/kitty_model.dart';
import '../corrections/financial_correction_dialog.dart';
import '../../core/ui/semantic_colors.dart';
import '../ledger/payment_repository.dart';
import '../members/enrollment_repository.dart';
import 'payout_repository.dart';

class PayoutCyclesPage extends StatefulWidget {
  const PayoutCyclesPage({
    required this.kitty,
    required this.repository,
    this.cycleNumber,
    super.key,
  });

  final KittyRecord kitty;
  final PayoutRepository repository;
  final int? cycleNumber;

  @override
  State<PayoutCyclesPage> createState() => _PayoutCyclesPageState();
}

class _PayoutCyclesPageState extends State<PayoutCyclesPage> {
  late Future<List<PayoutCycleSummary>> _cycles;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _cycles = widget.repository.getCycles(widget.kitty.id);
  }

  Future<void> _record(PayoutCycleSummary cycle) async {
    final amount = cycle.expectedAmountPaise;
    if (amount == null || cycle.slotOptions.isEmpty) {
      _showMessage(
        widget.kitty.mode == KittyMode.luckyDraw && cycle.slotOptions.isEmpty
            ? 'Select a draw winner before recording the payout.'
            : 'Settle the winning bid before recording the payout.',
      );
      return;
    }

    final correcting = cycle.payout != null;
    if (correcting) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Correct past payout?'),
          content: const Text(
            'This will replace the recorded payout and add a before-and-after '
            'entry to the local audit history.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Continue'),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => _PayoutFormDialog(
        kitty: widget.kitty,
        cycle: cycle,
        repository: widget.repository,
        confirmedCorrection: correcting,
      ),
    );
    if (saved == true && mounted) {
      setState(_reload);
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _reverse(PayoutCycleSummary cycle) async {
    final preview = await widget.repository.previewPayoutCorrection(
      cycleId: cycle.id,
    );
    if (!mounted) return;
    await showFinancialCorrectionDialog(
      context: context,
      title: 'Reverse payout',
      preview: preview,
      confirm: (reason) =>
          widget.repository.reversePayout(cycleId: cycle.id, reason: reason),
    );
    if (mounted) setState(_reload);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.cycleNumber == null
              ? '${widget.kitty.name} payouts'
              : '${widget.kitty.name} · Cycle ${widget.cycleNumber} payout',
        ),
      ),
      body: FutureBuilder<List<PayoutCycleSummary>>(
        future: _cycles,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Could not load payouts: ${snapshot.error}'),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final cycles = snapshot.data!
              .where(
                (cycle) =>
                    widget.cycleNumber == null ||
                    cycle.cycleNumber == widget.cycleNumber,
              )
              .toList();
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [for (final cycle in cycles) _cycleCard(cycle)],
          );
        },
      ),
    );
  }

  Widget _cycleCard(PayoutCycleSummary cycle) {
    final payout = cycle.payout;
    final canRecord =
        cycle.expectedAmountPaise != null && cycle.slotOptions.isNotEmpty;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cycle ${cycle.cycleNumber}',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              'Due ${MaterialLocalizations.of(context).formatMediumDate(cycle.dueAt)}',
            ),
            const SizedBox(height: 6),
            SemanticStatusChip(
              status: payout == null
                  ? SemanticStatus.pending
                  : SemanticStatus.completed,
              label: payout == null ? 'Payout pending' : 'Payout paid',
            ),
            if (payout == null)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('Payout not recorded'),
              )
            else ...[
              const SizedBox(height: 8),
              Text(
                'Paid ${Money.fromPaise(payout.amountPaise).format()} · '
                '${PaymentMode.values.singleWhere((mode) => mode.name == payout.paymentMode).label}',
              ),
              Text(
                'Slot ${cycle.payoutSlotNumber ?? 'not assigned'} · '
                '${MaterialLocalizations.of(context).formatMediumDate(DateTime.fromMillisecondsSinceEpoch(payout.paidAt))}',
              ),
              for (final entry in cycle.allocationsByHolderId.entries)
                Text(
                  '${_holderName(cycle, entry.key)}: '
                  '${Money.fromPaise(entry.value).format()}',
                ),
            ],
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                children: [
                  if (payout != null)
                    OutlinedButton(
                      onPressed: () => _reverse(cycle),
                      child: const Text('Reverse payout'),
                    ),
                  OutlinedButton(
                    onPressed: canRecord ? () => _record(cycle) : null,
                    child: Text(
                      payout == null ? 'Record payout' : 'Correct payout',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _holderName(PayoutCycleSummary cycle, String holderId) {
    for (final slot in cycle.slotOptions) {
      for (final holder in slot.holders) {
        if (holder.id == holderId) return holder.memberName;
      }
    }
    return 'Member';
  }
}

class _PayoutFormDialog extends StatefulWidget {
  const _PayoutFormDialog({
    required this.kitty,
    required this.cycle,
    required this.repository,
    required this.confirmedCorrection,
  });

  final KittyRecord kitty;
  final PayoutCycleSummary cycle;
  final PayoutRepository repository;
  final bool confirmedCorrection;

  @override
  State<_PayoutFormDialog> createState() => _PayoutFormDialogState();
}

class _PayoutFormDialogState extends State<_PayoutFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _slotId;
  late DateTime _paidAt;
  late PaymentMode _paymentMode;
  late Map<String, TextEditingController> _allocationControllers;
  String? _receiptUri;
  String? _signatureUri;
  String? _error;
  bool _saving = false;

  PayoutSlotOption get _selectedSlot =>
      widget.cycle.slotOptions.singleWhere((slot) => slot.id == _slotId);

  @override
  void initState() {
    super.initState();
    _slotId =
        widget.cycle.payoutSlotId != null &&
            widget.cycle.slotOptions.any(
              (slot) => slot.id == widget.cycle.payoutSlotId,
            )
        ? widget.cycle.payoutSlotId!
        : widget.cycle.slotOptions.first.id;
    final payout = widget.cycle.payout;
    _paidAt = payout == null
        ? DateTime.now()
        : DateTime.fromMillisecondsSinceEpoch(payout.paidAt);
    _paymentMode = PaymentMode.values.firstWhere(
      (mode) => mode.name == payout?.paymentMode,
      orElse: () => PaymentMode.cash,
    );
    _receiptUri = payout?.receiptUri;
    _signatureUri = payout?.signatureUri;
    _allocationControllers = _createAllocationControllers();
  }

  @override
  void dispose() {
    for (final controller in _allocationControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Map<String, TextEditingController> _createAllocationControllers() {
    final savedAllocations = widget.cycle.payoutSlotId == _slotId
        ? widget.cycle.allocationsByHolderId
        : const <String, int>{};
    final defaults = calculateInstallmentShares(
      amountPaise: widget.cycle.expectedAmountPaise!,
      holders: [
        for (final holder in _selectedSlot.holders)
          SlotHolderInput(
            memberId: holder.memberId,
            shareBasisPoints: holder.shareBasisPoints,
          ),
      ],
    );
    final defaultByMember = {
      for (final share in defaults) share.memberId: share.amountPaise,
    };
    return {
      for (final holder in _selectedSlot.holders)
        holder.id: TextEditingController(
          text: _formatAmount(
            savedAllocations[holder.id] ?? defaultByMember[holder.memberId]!,
          ),
        ),
    };
  }

  Future<void> _chooseSlot(String? slotId) async {
    if (slotId == null || slotId == _slotId) return;
    for (final controller in _allocationControllers.values) {
      controller.dispose();
    }
    setState(() {
      _slotId = slotId;
      _allocationControllers = _createAllocationControllers();
    });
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

  Future<void> _pickAttachment({required bool signature}) async {
    try {
      final result = await FilePicker.pickFiles(type: FileType.image);
      if (result.isEmpty) return;
      final file = result.single;
      final bytes = file.path == null
          ? null
          : await File(file.path!).readAsBytes();
      if (bytes == null) {
        throw StateError('The selected image could not be read.');
      }
      final documents = await getApplicationDocumentsDirectory();
      final directory = Directory(
        '${documents.path}${Platform.pathSeparator}payout_attachments',
      );
      await directory.create(recursive: true);
      final safeName = file.name.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
      final destination = File(
        '${directory.path}${Platform.pathSeparator}${generateId()}_$safeName',
      );
      await destination.writeAsBytes(bytes, flush: true);
      if (mounted) {
        setState(() {
          if (signature) {
            _signatureUri = destination.path;
          } else {
            _receiptUri = destination.path;
          }
        });
      }
    } on PlatformException catch (error) {
      if (mounted) setState(() => _error = 'Could not choose image: $error');
    } on FileSystemException catch (error) {
      if (mounted) {
        setState(() => _error = 'Could not save image locally: $error');
      }
    } on StateError catch (error) {
      if (mounted) setState(() => _error = error.message.toString());
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final allocations = <String, int>{};
    for (final entry in _allocationControllers.entries) {
      final amount = Money.parseRupees(entry.value.text);
      if (amount == null) return;
      allocations[entry.key] = amount;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.repository.recordPayout(
        cycleId: widget.cycle.id,
        slotId: _slotId,
        paidAt: _paidAt,
        paymentMode: _paymentMode,
        allocationsByHolderId: allocations,
        receiptUri: _receiptUri,
        signatureUri: _signatureUri,
        confirmedCorrection: widget.confirmedCorrection,
      );
      if (mounted) Navigator.pop(context, true);
    } on ArgumentError catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = error.message.toString();
        });
      }
    } on StateError catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = error.message.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final expectedAmount = widget.cycle.expectedAmountPaise!;
    return AlertDialog(
      scrollable: true,
      title: Text('Cycle ${widget.cycle.cycleNumber} payout'),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Payout amount: ${Money.fromPaise(expectedAmount).format()}',
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _slotId,
                decoration: const InputDecoration(labelText: 'Winning slot'),
                items: [
                  for (final slot in widget.cycle.slotOptions)
                    DropdownMenuItem(
                      value: slot.id,
                      child: Text(
                        'Slot ${slot.slotNumber} · '
                        '${slot.holders.map((holder) => holder.memberName).join(', ')}',
                      ),
                    ),
                ],
                onChanged: _chooseSlot,
              ),
              for (final holder in _selectedSlot.holders)
                TextFormField(
                  key: ValueKey('allocation-${holder.id}'),
                  controller: _allocationControllers[holder.id],
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: '${holder.memberName} allocation (₹)',
                    prefixText: '₹ ',
                  ),
                  validator: (value) => Money.parseRupees(value ?? '') == null
                      ? 'Enter a rupee amount with up to 2 decimals.'
                      : null,
                ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _chooseDate,
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text(
                  'Paid ${MaterialLocalizations.of(context).formatMediumDate(_paidAt)}',
                ),
              ),
              DropdownButtonFormField<PaymentMode>(
                initialValue: _paymentMode,
                decoration: const InputDecoration(labelText: 'Payment mode'),
                items: [
                  for (final mode in PaymentMode.values)
                    DropdownMenuItem(value: mode, child: Text(mode.label)),
                ],
                onChanged: (mode) {
                  if (mode != null) setState(() => _paymentMode = mode);
                },
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => _pickAttachment(signature: false),
                icon: const Icon(Icons.receipt_long_outlined),
                label: Text(
                  _receiptUri == null
                      ? 'Attach receipt photo'
                      : 'Receipt attached',
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _pickAttachment(signature: true),
                icon: const Icon(Icons.draw_outlined),
                label: Text(
                  _signatureUri == null
                      ? 'Attach signature image'
                      : 'Signature attached',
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
          onPressed: _saving ? null : _save,
          child: Text(_saving ? 'Saving...' : 'Save payout'),
        ),
      ],
    );
  }

  String _formatAmount(int paise) =>
      '${paise ~/ 100}.${(paise % 100).toString().padLeft(2, '0')}';
}
