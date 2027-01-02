import 'package:material_ui/material_ui.dart';

import '../../core/domain/money.dart';
import '../kitties/kitty_model.dart';
import '../corrections/financial_correction_dialog.dart';
import '../../core/ui/semantic_colors.dart';
import 'auction_repository.dart';

class AuctionCyclesPage extends StatefulWidget {
  const AuctionCyclesPage({
    required this.kitty,
    required this.repository,
    this.cycleNumber,
    super.key,
  });

  final KittyRecord kitty;
  final AuctionRepository repository;
  final int? cycleNumber;

  @override
  State<AuctionCyclesPage> createState() => _AuctionCyclesPageState();
}

class _AuctionCyclesPageState extends State<AuctionCyclesPage> {
  late Future<List<AuctionCycle>> _cycles;

  @override
  void initState() {
    super.initState();
    _cycles = widget.repository.getCycles(widget.kitty.id);
  }

  void _reload() {
    setState(() {
      _cycles = widget.repository.getCycles(widget.kitty.id);
    });
  }

  Future<void> _settle(AuctionCycle cycle) async {
    final settlement = await showDialog<AuctionSettlement>(
      context: context,
      builder: (context) => _AuctionSettlementDialog(
        kitty: widget.kitty,
        cycle: cycle,
        repository: widget.repository,
      ),
    );
    if (settlement != null && mounted) _reload();
  }

  Future<void> _correct(AuctionCycle cycle) async {
    final discount = await showDialog<int>(
      context: context,
      builder: (context) => const _AuctionCorrectionValueDialog(),
    );
    if (discount == null || !mounted) return;
    final preview = await widget.repository.previewSettlementCorrection(
      cycleId: cycle.id,
    );
    if (!mounted) return;
    await showFinancialCorrectionDialog(
      context: context,
      title: 'Correct auction settlement',
      preview: preview,
      confirm: (reason) => widget.repository.correctSettlement(
        cycleId: cycle.id,
        discountPaise: discount,
        reason: reason,
      ),
    );
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.cycleNumber == null
              ? '${widget.kitty.name} auctions'
              : '${widget.kitty.name} · Cycle ${widget.cycleNumber} auction',
        ),
      ),
      body: FutureBuilder<List<AuctionCycle>>(
        future: _cycles,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Could not load auction cycles: ${snapshot.error}'),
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
            children: [for (final cycle in cycles) _cycleCard(context, cycle)],
          );
        },
      ),
    );
  }

  Widget _cycleCard(BuildContext context, AuctionCycle cycle) {
    final calculation = cycle.calculation;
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
            Text(
              'Pot ${Money.fromPaise(cycle.totalPotPaise).format()} · '
              '${cycle.activeSlotCount} active slots',
            ),
            const SizedBox(height: 6),
            SemanticStatusChip(
              status: calculation == null
                  ? SemanticStatus.pending
                  : SemanticStatus.completed,
              label: calculation == null
                  ? 'Awaiting bid'
                  : 'Settlement recorded',
            ),
            if (calculation != null) ...[
              const SizedBox(height: 8),
              Text(
                'Discount ${Money.fromPaise(calculation.discountPaise).format()}',
              ),
              Text(
                'Organizer commission '
                '${Money.fromPaise(calculation.commissionPaise).format()}',
              ),
              Text(
                'Winner payout ${Money.fromPaise(calculation.payoutPaise).format()}',
              ),
              Text(
                'Dividends: ${calculation.dividendBasis == DividendBasis.members ? 'per member' : 'per slot'} · '
                '${cycle.disposition == DividendDisposition.nextInstallment ? 'credited to next installment' : 'separate distribution'}',
              ),
              Text(
                'Total dividends '
                '${Money.fromPaise(calculation.totalDividendsPaise).format()}',
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton(
                  onPressed: () => _correct(cycle),
                  child: const Text('Correct settlement'),
                ),
              ),
            ] else ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.tonal(
                  onPressed: cycle.activeSlotCount == 0
                      ? null
                      : () => _settle(cycle),
                  child: const Text('Record winning bid'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AuctionCorrectionValueDialog extends StatefulWidget {
  const _AuctionCorrectionValueDialog();

  @override
  State<_AuctionCorrectionValueDialog> createState() =>
      _AuctionCorrectionValueDialogState();
}

class _AuctionCorrectionValueDialogState
    extends State<_AuctionCorrectionValueDialog> {
  final _discountController = TextEditingController();

  @override
  void dispose() {
    _discountController.dispose();
    super.dispose();
  }

  void _submit() {
    final discount = Money.parseRupees(_discountController.text);
    if (discount == null) return;
    Navigator.pop(context, discount);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Correct auction bid discount'),
      content: TextField(
        controller: _discountController,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: const InputDecoration(
          labelText: 'Corrected discount',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Preview')),
      ],
    );
  }
}

class _AuctionSettlementDialog extends StatefulWidget {
  const _AuctionSettlementDialog({
    required this.kitty,
    required this.cycle,
    required this.repository,
  });

  final KittyRecord kitty;
  final AuctionCycle cycle;
  final AuctionRepository repository;

  @override
  State<_AuctionSettlementDialog> createState() =>
      _AuctionSettlementDialogState();
}

class _AuctionSettlementDialogState extends State<_AuctionSettlementDialog> {
  final _formKey = GlobalKey<FormState>();
  final _discountController = TextEditingController();
  late DividendDisposition _disposition;
  String? _error;

  @override
  void initState() {
    super.initState();
    _disposition =
        widget.cycle.cycleNumber == widget.kitty.cycleCount &&
            widget.cycle.disposition == DividendDisposition.nextInstallment
        ? DividendDisposition.separateDistribution
        : widget.cycle.disposition;
  }

  @override
  void dispose() {
    _discountController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final discountPaise = Money.parseRupees(_discountController.text);
    if (discountPaise == null) return;
    try {
      final settlement = await widget.repository.settleCycle(
        cycleId: widget.cycle.id,
        discountPaise: discountPaise,
        dispositionOverride: _disposition,
      );
      if (mounted) Navigator.pop(context, settlement);
    } on ArgumentError catch (error) {
      setState(() => _error = error.message.toString());
    } on StateError catch (error) {
      setState(() => _error = error.message.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Cycle ${widget.cycle.cycleNumber} winning bid'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Total pot: ${Money.fromPaise(widget.cycle.totalPotPaise).format()}',
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _discountController,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Winning discount (₹)',
                prefixText: '₹ ',
              ),
              validator: (value) {
                final discount = Money.parseRupees(value ?? '');
                if (discount == null || discount < 0) {
                  return 'Enter a valid discount.';
                }
                if (discount > widget.cycle.totalPotPaise) {
                  return 'Discount cannot exceed the pot.';
                }
                return null;
              },
            ),
            const SizedBox(height: 8),
            Text(
              'Dividends are ${widget.kitty.dividendBasis == DividendBasis.members ? 'per member' : 'per slot'}; '
              '${_disposition == DividendDisposition.nextInstallment ? 'they will credit the next installment' : 'they will be recorded separately'}.',
            ),
            DropdownButtonFormField<DividendDisposition>(
              initialValue: _disposition,
              decoration: const InputDecoration(
                labelText: 'Dividend disposition',
              ),
              items: [
                if (widget.cycle.cycleNumber < widget.kitty.cycleCount)
                  const DropdownMenuItem(
                    value: DividendDisposition.nextInstallment,
                    child: Text('Credit next installment'),
                  ),
                const DropdownMenuItem(
                  value: DividendDisposition.separateDistribution,
                  child: Text('Separate distribution'),
                ),
              ],
              onChanged: (disposition) {
                if (disposition != null) {
                  setState(() => _disposition = disposition);
                }
              },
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
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Settle cycle')),
      ],
    );
  }
}
