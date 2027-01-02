import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/money.dart';
import '../draws/auction_pages.dart';
import '../draws/auction_repository.dart';
import '../draws/draw_pages.dart';
import '../draws/draw_repository.dart';
import '../draws/payout_pages.dart';
import '../draws/payout_repository.dart';
import '../kitties/kitty_model.dart';
import '../kitties/kitty_repository.dart';
import '../kitties/kitty_redemption_action.dart';
import '../kitties/retail_valuation_repository.dart';
import '../ledger/payment_repository.dart';
import '../ledger/payment_pages.dart';
import '../members/enrollment_repository.dart';
import '../members/enrollment_pages.dart';
import '../members/member_history_page.dart';
import '../members/member_model.dart';
import '../members/member_reliability_repository.dart';
import '../corrections/financial_correction_dialog.dart';
import '../backup/financial_report_service.dart';
import '../../core/ui/semantic_colors.dart';

class KittyDetailPage extends StatefulWidget {
  const KittyDetailPage({
    required this.database,
    required this.kitty,
    super.key,
  });

  final AppDatabase database;
  final KittyRecord kitty;

  @override
  State<KittyDetailPage> createState() => _KittyDetailPageState();
}

class _KittyDetailPageState extends State<KittyDetailPage> {
  int _reloadToken = 0;
  bool _redeemed = false;
  late Future<_NextAction?> _nextAction;

  @override
  void initState() {
    super.initState();
    _nextAction = _loadNextAction();
  }

  void _reload() {
    setState(() {
      _reloadToken++;
      _nextAction = _loadNextAction();
    });
  }

  Future<void> _markRedeemed() async {
    final redeemed = await confirmAndMarkKittyRedeemed(
      context: context,
      repository: KittyRepository(widget.database),
      kitty: widget.kitty,
    );
    if (redeemed && mounted) {
      setState(() {
        _redeemed = true;
        _reloadToken++;
        _nextAction = _loadNextAction();
      });
    }
  }

  Future<void> _openLedger({String? memberId, int? cycleNumber}) {
    final kitty = widget.kitty;
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: Text(
              cycleNumber == null
                  ? '${kitty.name} installment ledger'
                  : '${kitty.name} · Cycle $cycleNumber ledger',
            ),
          ),
          body: LedgerPage(
            repository: PaymentRepository(widget.database),
            kittyId: kitty.id,
            memberId: memberId,
            cycleNumber: cycleNumber,
            refreshPenalties: false,
          ),
        ),
      ),
    );
  }

  Future<void> _openDrawCycle(int cycleNumber) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => DrawCyclesPage(
          kitty: widget.kitty,
          repository: DrawRepository(widget.database),
          cycleNumber: cycleNumber,
        ),
      ),
    );
  }

  Future<void> _openAuctionCycle(int cycleNumber) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => AuctionCyclesPage(
          kitty: widget.kitty,
          repository: AuctionRepository(widget.database),
          cycleNumber: cycleNumber,
        ),
      ),
    );
  }

  Future<void> _openPayoutCycle(int cycleNumber) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => PayoutCyclesPage(
          kitty: widget.kitty,
          repository: PayoutRepository(widget.database),
          cycleNumber: cycleNumber,
        ),
      ),
    );
  }

  Future<void> _openEnrollment() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => EnrollmentFormPage(
          database: widget.database,
          initialKittyId: widget.kitty.id,
        ),
      ),
    );
    if (saved == true && mounted) {
      _reload();
    }
  }

  Future<void> _correctCycle(KittyCycle cycle) async {
    final amountController = TextEditingController(
      text: Money.formatForInput(widget.kitty.installmentPaise),
    );
    var dueAt = DateTime.fromMillisecondsSinceEpoch(cycle.dueAt);
    final amount = await showDialog<int>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text('Correct cycle ${cycle.cycleNumber}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Corrected installment amount',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextButton.icon(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: dueAt,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    setDialogState(() => dueAt = picked);
                  }
                },
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text(
                  'Due date ${MaterialLocalizations.of(context).formatMediumDate(dueAt)}',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final paise = Money.parseRupees(amountController.text);
                if (paise != null) Navigator.pop(context, paise);
              },
              child: const Text('Preview'),
            ),
          ],
        ),
      ),
    );
    amountController.dispose();
    if (amount == null || !mounted) return;

    final repository = KittyRepository(widget.database);
    final preview = await repository.previewCycleCorrection(
      cycleId: cycle.id,
      amountPaise: amount,
      dueAt: dueAt,
    );
    if (!mounted) return;
    await showFinancialCorrectionDialog(
      context: context,
      title: 'Confirm cycle correction',
      preview: preview,
      confirm: (reason) => repository.correctCycle(
        cycleId: cycle.id,
        amountPaise: amount,
        dueAt: dueAt,
        reason: reason,
      ),
    );
    if (mounted) _reload();
  }

  Future<_NextAction?> _loadNextAction() async {
    final kitty = widget.kitty;
    if (_redeemed ||
        kitty.status == 'completed' ||
        kitty.status == 'redeemed') {
      return null;
    }

    final holders = await EnrollmentRepository(widget.database)
        .getSlotHoldersForKitty(kitty.id);
    if (holders.isEmpty) {
      return const _NextAction(
        label: 'Enroll members',
        subtitle: 'Add at least one slot before running kitty activity.',
        kind: _NextActionKind.enroll,
      );
    }

    final dues = await PaymentRepository(widget.database)
        .getDues(kittyId: kitty.id, refreshPenalties: false);
    final overdue = dues.where(
      (due) =>
          due.status == DueStatus.overdue ||
          due.status == DueStatus.partial ||
          due.outstandingPaise > 0,
    );
    if (overdue.isNotEmpty) {
      final due = overdue.first;
      return _NextAction(
        label: 'Record a payment',
        subtitle:
            '${due.memberName} has an outstanding installment for cycle ${due.cycleNumber}.',
        kind: _NextActionKind.payment,
        cycleNumber: due.cycleNumber,
      );
    }

    final cycles = await KittyRepository(widget.database).getCycles(kitty.id);
    if (kitty.mode == KittyMode.luckyDraw) {
      for (final cycle in cycles) {
        if (cycle.winnerMemberId == null) {
          return _NextAction(
            label: 'Run Lucky Draw',
            subtitle: 'Cycle ${cycle.cycleNumber} is ready for draw activity.',
            kind: _NextActionKind.draw,
            cycleNumber: cycle.cycleNumber,
          );
        }
        if (cycle.payoutStatus == 'pending') {
          return _NextAction(
            label: 'Record payout',
            subtitle: 'Cycle ${cycle.cycleNumber} has a winner to be paid.',
            kind: _NextActionKind.payout,
            cycleNumber: cycle.cycleNumber,
          );
        }
      }
    } else if (kitty.mode == KittyMode.auction) {
      for (final cycle in cycles) {
        if (cycle.bidDiscountPaise == null) {
          return _NextAction(
            label: 'Run auction',
            subtitle: 'Cycle ${cycle.cycleNumber} is ready for bidding.',
            kind: _NextActionKind.auction,
            cycleNumber: cycle.cycleNumber,
          );
        }
        if (cycle.payoutStatus == 'pending') {
          return _NextAction(
            label: 'Record payout',
            subtitle: 'Cycle ${cycle.cycleNumber} is settled and needs payout.',
            kind: _NextActionKind.payout,
            cycleNumber: cycle.cycleNumber,
          );
        }
      }
    } else if (kitty.status != 'redeemed') {
      return const _NextAction(
        label: 'Mark scheme redeemed',
        subtitle: 'Record the existing redemption after cycle completion.',
        kind: _NextActionKind.redeem,
      );
    }
    return null;
  }

  Future<void> _runNextAction(_NextAction action) async {
    switch (action.kind) {
      case _NextActionKind.enroll:
        await _openEnrollment();
      case _NextActionKind.payment:
        await _openLedger(cycleNumber: action.cycleNumber);
      case _NextActionKind.draw:
        await _openDrawCycle(action.cycleNumber!);
      case _NextActionKind.auction:
        await _openAuctionCycle(action.cycleNumber!);
      case _NextActionKind.payout:
        await _openPayoutCycle(action.cycleNumber!);
      case _NextActionKind.redeem:
        await _markRedeemed();
    }
  }

  @override
  Widget build(BuildContext context) {
    final kitty = widget.kitty;
    return Scaffold(
      appBar: AppBar(
        title: Text(kitty.name),
        actions: [
          IconButton(
            tooltip: 'Refresh kitty details',
            onPressed: _reload,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _OverviewHeader(
            title: kitty.name,
            subtitle: [
              _kittyModeLabel(kitty.mode),
              _statusLabel(_redeemed ? 'redeemed' : kitty.status),
              '${kitty.cycleCount} cycles',
            ].join(' · '),
            detail:
                '${Money.fromPaise(kitty.installmentPaise).format()} per slot',
          ),
          FutureBuilder<_NextAction?>(
            future: _nextAction,
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data == null) {
                return const SizedBox.shrink();
              }
              final action = snapshot.data!;
              return Card(
                child: Padding(
                  key: const ValueKey('kitty-next-action'),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.auto_awesome_outlined),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              action.label,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(action.subtitle),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () => _runNextAction(action),
                        child: Text(action.label),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          _OverviewSection<KittySlotHolderDetails>(
            title: 'Members and slots',
            reloadToken: _reloadToken,
            load: () =>
                EnrollmentRepository(widget.database)
                    .getSlotHoldersForKitty(kitty.id),
            emptyMessage: 'No members are enrolled in this kitty.',
            itemBuilder: (context, holder) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.person_outline),
              title: Text('Slot ${holder.slotNumber} · ${holder.memberName}'),
              subtitle: Text(
                '${_shareLabel(holder.shareBasisPoints)} · '
                '${holder.isSlotActive ? 'Active slot' : 'Inactive slot'}',
              ),
            ),
          ),
          _OverviewSection<LedgerDueRow>(
            title: 'Dues and payments',
            reloadToken: _reloadToken,
            load: () =>
                PaymentRepository(widget.database)
                    .getDues(kittyId: kitty.id, refreshPenalties: false),
            onShowAll: () => _openLedger(),
            emptyMessage: 'No installment dues are available.',
            itemBuilder: (context, due) => ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => _openLedger(
                memberId: due.memberId,
                cycleNumber: due.cycleNumber,
              ),
              leading: const Icon(Icons.receipt_long_outlined),
              title: Text('Cycle ${due.cycleNumber} · Slot ${due.slotNumber}'),
              subtitle: Text(
                '${due.memberName} · ${due.status.label} · '
                'Paid ${Money.fromPaise(due.amountPaidPaise).format()} of '
                '${Money.fromPaise(due.installmentAfterCreditPaise).format()}'
                '${due.due.penaltyPaise > 0 ? ' · Late fee ${Money.fromPaise(due.due.penaltyPaise).format()}' : ''}',
              ),
            ),
          ),
          _OverviewSection<KittyCycle>(
            title: 'Cycles and status',
            reloadToken: _reloadToken,
            load: () => KittyRepository(widget.database).getCycles(kitty.id),
            emptyMessage: 'No cycles are scheduled.',
            itemBuilder: (context, cycle) => ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: switch (kitty.mode) {
                KittyMode.luckyDraw => () => _openDrawCycle(cycle.cycleNumber),
                KittyMode.auction => () => _openAuctionCycle(cycle.cycleNumber),
                KittyMode.retailGold => null,
              },
              leading: const Icon(Icons.event_outlined),
              title: Text('Cycle ${cycle.cycleNumber}'),
              subtitle: Text(
                [
                  'Due ${MaterialLocalizations.of(context).formatMediumDate(DateTime.fromMillisecondsSinceEpoch(cycle.dueAt))}',
                  if (cycle.isFreeInstallment) 'Free installment',
                  if (cycle.retailBonusPaise > 0)
                    'Bonus ${Money.fromPaise(cycle.retailBonusPaise).format()}',
                  if (cycle.winnerMemberId != null) 'Draw winner selected',
                  if (cycle.bidDiscountPaise != null)
                    'Auction settled · ${Money.fromPaise(cycle.payoutPaise ?? 0).format()} payout',
                  if (cycle.payoutStatus != 'pending')
                    'Payout ${_statusLabel(cycle.payoutStatus)}',
                ].join(' · '),
              ),
              trailing: IconButton(
                tooltip: 'Correct cycle',
                onPressed: () => _correctCycle(cycle),
                icon: const Icon(Icons.edit_calendar_outlined),
              ),
            ),
          ),
          if (kitty.mode == KittyMode.retailGold &&
              kitty.status != 'redeemed' &&
              !_redeemed)
            Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: const Text('Mark scheme redeemed'),
                subtitle: const Text(
                  'Open the existing redemption confirmation.',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: _markRedeemed,
              ),
            ),
          if (kitty.mode == KittyMode.luckyDraw)
            _OverviewSection<DrawCycleResult>(
              title: 'Lucky draw results',
              reloadToken: _reloadToken,
              load: () => DrawRepository(widget.database).getCycles(kitty.id),
              emptyMessage: 'No draw cycles are available.',
              itemBuilder: (context, result) => ListTile(
                contentPadding: EdgeInsets.zero,
                onTap: () => _openDrawCycle(result.cycleNumber),
                leading: const Icon(Icons.casino_outlined),
                title: Text('Cycle ${result.cycleNumber}'),
                subtitle: Text(result.winnerName ?? 'Winner not selected'),
                trailing: result.isLocked
                    ? const Icon(Icons.lock_outline)
                    : null,
              ),
            ),
          if (kitty.mode == KittyMode.auction)
            _OverviewSection<AuctionCycle>(
              title: 'Auction results',
              reloadToken: _reloadToken,
              load: () =>
                  AuctionRepository(widget.database).getCycles(kitty.id),
              emptyMessage: 'No auction cycles are available.',
              itemBuilder: (context, cycle) {
                final calculation = cycle.calculation;
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  onTap: () => _openAuctionCycle(cycle.cycleNumber),
                  leading: const Icon(Icons.gavel_outlined),
                  title: Text('Cycle ${cycle.cycleNumber}'),
                  subtitle: Text(
                    calculation == null
                        ? 'No winning bid recorded · '
                              '${cycle.activeSlotCount} active slots'
                        : 'Discount ${Money.fromPaise(calculation.discountPaise).format()} · '
                              'Payout ${Money.fromPaise(calculation.payoutPaise).format()} · '
                              'Dividends ${Money.fromPaise(calculation.totalDividendsPaise).format()}',
                  ),
                );
              },
            ),
          if (kitty.mode != KittyMode.retailGold)
            _OverviewSection<PayoutCycleSummary>(
              title: 'Payouts',
              reloadToken: _reloadToken,
              load: () => PayoutRepository(widget.database).getCycles(kitty.id),
              emptyMessage: 'No payout cycles are available.',
              itemBuilder: (context, cycle) => ListTile(
                contentPadding: EdgeInsets.zero,
                onTap: () => _openPayoutCycle(cycle.cycleNumber),
                leading: const Icon(Icons.payments_outlined),
                title: Text('Cycle ${cycle.cycleNumber}'),
                subtitle: Text(
                  cycle.payout == null
                      ? 'Payout not recorded'
                      : 'Paid ${Money.fromPaise(cycle.payout!.amountPaise).format()} · '
                            '${_statusLabel(cycle.payout!.status)}'
                            '${cycle.payoutSlotNumber == null ? '' : ' · Slot ${cycle.payoutSlotNumber}'}',
                ),
              ),
            ),
          if (kitty.mode == KittyMode.retailGold)
            _OverviewSection<RetailValuationDetails>(
              title: 'Retail valuations and redemptions',
              reloadToken: _reloadToken,
              load: () =>
                  RetailValuationRepository(widget.database)
                      .getForKitty(kitty.id),
              emptyMessage: 'No retail valuations are recorded yet.',
              itemBuilder: (context, detail) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.diamond_outlined),
                title: Text(
                  'Cycle ${detail.cycleNumber} · Slot ${detail.slotNumber}',
                ),
                subtitle: Text(_valuationLabel(detail.valuation)),
              ),
            ),
        ],
      ),
    );
  }
}

enum _NextActionKind { enroll, payment, draw, auction, payout, redeem }

class _NextAction {
  const _NextAction({
    required this.label,
    required this.subtitle,
    required this.kind,
    this.cycleNumber,
  });

  final String label;
  final String subtitle;
  final _NextActionKind kind;
  final int? cycleNumber;
}

class MemberDetailPage extends StatefulWidget {
  const MemberDetailPage({
    required this.database,
    required this.member,
    super.key,
  });

  final AppDatabase database;
  final MemberRecord member;

  @override
  State<MemberDetailPage> createState() => _MemberDetailPageState();
}

class _MemberDetailPageState extends State<MemberDetailPage> {
  int _reloadToken = 0;
  late Future<List<MemberKittySlotDetails>> _associations;
  Future<SelectedKittyMemberSummary>? _summary;
  String? _selectedKittyId;

  @override
  void initState() {
    super.initState();
    _reloadAssociations();
  }

  void _reloadAssociations() {
    _associations = EnrollmentRepository(widget.database)
        .getSlotHoldersForMember(widget.member.id);
  }

  void _reload() {
    setState(() {
      _reloadToken++;
      _reloadAssociations();
      if (_selectedKittyId != null) {
        _loadSummary(_selectedKittyId!);
      }
    });
  }

  void _loadSummary(String kittyId) {
    _selectedKittyId = kittyId;
    _summary = FinancialReportService(widget.database)
        .createMemberKittySummary(memberId: widget.member.id, kittyId: kittyId);
  }

  Future<KittyRecord?> _findKitty(String kittyId) async {
    try {
      final kitty = await KittyRepository(widget.database).findById(kittyId);
      if (kitty == null) {
        _showNavigationMessage('This kitty is no longer available.');
      }
      return kitty;
    } on Exception catch (error) {
      _showNavigationMessage('Could not open kitty workflow: $error');
      return null;
    }
  }

  void _showNavigationMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openKitty(String kittyId) async {
    final kitty = await _findKitty(kittyId);
    if (!mounted) return;
    if (kitty == null) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) =>
            KittyDetailPage(database: widget.database, kitty: kitty),
      ),
    );
  }

  Future<void> _openLedger({
    String? kittyId,
    String? kittyName,
    int? cycleNumber,
  }) {
    final member = widget.member;
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: Text(
              kittyId == null || cycleNumber == null
                  ? 'Payments for ${member.name}'
                  : '${kittyName ?? kittyId} · Cycle $cycleNumber ledger',
            ),
          ),
          body: LedgerPage(
            repository: PaymentRepository(widget.database),
            kittyId: kittyId,
            memberId: member.id,
            cycleNumber: cycleNumber,
            refreshPenalties: false,
          ),
        ),
      ),
    );
  }

  Future<void> _openDrawActivity(MemberDrawActivity activity) async {
    final kitty = await _findKitty(activity.kittyId);
    if (!mounted) return;
    if (kitty == null) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => DrawCyclesPage(
          kitty: kitty,
          repository: DrawRepository(widget.database),
          cycleNumber: activity.result.cycleNumber,
        ),
      ),
    );
  }

  Future<void> _openPayoutActivity(MemberPayoutActivity activity) async {
    final kitty = await _findKitty(activity.kittyId);
    if (!mounted) return;
    if (kitty == null) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => PayoutCyclesPage(
          kitty: kitty,
          repository: PayoutRepository(widget.database),
          cycleNumber: activity.cycleNumber,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final member = widget.member;
    return Scaffold(
      appBar: AppBar(
        title: Text(member.name),
        actions: [
          IconButton(
            tooltip: 'Refresh member details',
            onPressed: _reload,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _OverviewHeader(
            title: member.name,
            subtitle: member.phone?.isNotEmpty == true
                ? member.phone!
                : 'No phone number',
            detail: member.upiId?.isNotEmpty == true
                ? 'UPI · ${member.upiId}'
                : 'Member activity across kitties',
          ),
          FutureBuilder<List<MemberKittySlotDetails>>(
            future: _associations,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const SizedBox.shrink();
              }
              if (!snapshot.hasData) {
                return const LinearProgressIndicator();
              }
              final associationsByKitty = <String, MemberKittySlotDetails>{};
              for (final association in snapshot.data!) {
                associationsByKitty.putIfAbsent(
                  association.kittyId,
                  () => association,
                );
              }
              if (associationsByKitty.isEmpty) {
                return const SizedBox.shrink();
              }
              if (_selectedKittyId == null ||
                  !associationsByKitty.containsKey(_selectedKittyId)) {
                final firstId = associationsByKitty.keys.first;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!mounted) return;
                  setState(() => _loadSummary(firstId));
                });
              }
              final associations = associationsByKitty.values.toList()
                ..sort(
                  (left, right) => left.kittyName.toLowerCase().compareTo(
                    right.kittyName.toLowerCase(),
                  ),
                );
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue:
                        _selectedKittyId != null &&
                            associationsByKitty.containsKey(_selectedKittyId)
                        ? _selectedKittyId
                        : associations.first.kittyId,
                    decoration: const InputDecoration(
                      labelText: 'Selected kitty financial summary',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      for (final association in associations)
                        DropdownMenuItem(
                          value: association.kittyId,
                          child: Text(association.kittyName),
                        ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() => _loadSummary(value));
                    },
                  ),
                  const SizedBox(height: 10),
                  FutureBuilder<SelectedKittyMemberSummary>(
                    future: _summary,
                    builder: (context, summarySnapshot) {
                      if (!snapshot.hasData && !summarySnapshot.hasData) {
                        return const SizedBox(
                          height: 96,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      if (summarySnapshot.hasError) {
                        return const Card(
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Text('Could not load this kitty summary.'),
                          ),
                        );
                      }
                      if (!summarySnapshot.hasData) {
                        return const SizedBox.shrink();
                      }
                      return _MemberKittySummaryCard(
                        summary: summarySnapshot.data!,
                      );
                    },
                  ),
                ],
              );
            },
          ),
          _OverviewSection<MemberKittySlotDetails>(
            title: 'Kitties and slots',
            reloadToken: _reloadToken,
            load: () =>
                EnrollmentRepository(widget.database)
                    .getSlotHoldersForMember(member.id),
            emptyMessage: 'This member is not enrolled in a kitty yet.',
            itemBuilder: (context, slot) => ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => _openKitty(slot.kittyId),
              leading: const Icon(Icons.groups_outlined),
              title: Text('${slot.kittyName} · Slot ${slot.slotNumber}'),
              subtitle: Text(
                '${_kittyModeLabel(KittyMode.values.byName(slot.kittyMode))} · '
                '${_shareLabel(slot.shareBasisPoints)} · '
                '${slot.isSlotActive ? 'Active slot' : 'Inactive slot'} · '
                '${_statusLabel(slot.kittyStatus)}',
              ),
            ),
          ),
          _OverviewSection<LedgerDueRow>(
            title: 'Payments by kitty',
            reloadToken: _reloadToken,
            load: () =>
                PaymentRepository(widget.database)
                    .getDues(memberId: member.id, refreshPenalties: false),
            onShowAll: () => _openLedger(),
            emptyMessage: 'No installment activity is recorded.',
            itemBuilder: (context, due) => ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => _openLedger(
                kittyId: due.kittyId,
                kittyName: due.kittyName,
                cycleNumber: due.cycleNumber,
              ),
              leading: const Icon(Icons.receipt_long_outlined),
              title: Text('${due.kittyName} · Cycle ${due.cycleNumber}'),
              subtitle: Text(
                'Slot ${due.slotNumber} · ${due.status.label} · '
                'Paid ${Money.fromPaise(due.amountPaidPaise).format()} of '
                '${Money.fromPaise(due.installmentAfterCreditPaise).format()}'
                '${due.due.penaltyPaise > 0 ? ' · Late fee ${Money.fromPaise(due.due.penaltyPaise).format()}' : ''}',
              ),
            ),
          ),
          _OverviewSection<MemberDrawActivity>(
            title: 'Lucky draw wins',
            reloadToken: _reloadToken,
            load: () =>
                DrawRepository(widget.database).getWinsForMember(member.id),
            emptyMessage: 'No draw wins are recorded.',
            itemBuilder: (context, activity) => ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => _openDrawActivity(activity),
              leading: const Icon(Icons.casino_outlined),
              title: Text(
                '${activity.kittyName} · Cycle ${activity.result.cycleNumber}',
              ),
              subtitle: Text(
                activity.result.isLocked ? 'Result locked' : 'Result recorded',
              ),
            ),
          ),
          _OverviewSection<MemberPayoutActivity>(
            title: 'Payout activity',
            reloadToken: _reloadToken,
            load: () =>
                PayoutRepository(widget.database)
                    .getActivitiesForMember(member.id),
            emptyMessage: 'No payout allocations are recorded.',
            itemBuilder: (context, activity) => ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => _openPayoutActivity(activity),
              leading: const Icon(Icons.payments_outlined),
              title: Text(
                '${activity.kittyName} · Cycle ${activity.cycleNumber}',
              ),
              subtitle: Text(
                'Slot ${activity.slotNumber} · '
                'Your allocation ${Money.fromPaise(activity.allocationPaise).format()} '
                'of ${Money.fromPaise(activity.payout.amountPaise).format()}',
              ),
            ),
          ),
          _OverviewSection<MemberReliabilityRecord>(
            title: 'Reliability history',
            reloadToken: _reloadToken,
            load: () =>
                MemberReliabilityRepository(widget.database)
                    .getForMember(member.id),
            emptyMessage: 'No reliability history is recorded.',
            itemBuilder: (context, record) => ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => MemberHistoryPage(
                    database: widget.database,
                    member: member,
                  ),
                ),
              ),
              leading: const Icon(Icons.history),
              title: Text(_reliabilityLabel(record.tag)),
              subtitle: Text(
                [
                  if (record.kittyId != null) 'Kitty ${record.kittyId}',
                  if (record.note?.isNotEmpty == true) record.note!,
                  MaterialLocalizations.of(context)
                      .formatMediumDate(record.createdAt),
                ].join(' · '),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberKittySummaryCard extends StatelessWidget {
  const _MemberKittySummaryCard({required this.summary});

  final SelectedKittyMemberSummary summary;

  @override
  Widget build(BuildContext context) {
    final balanceStatus = summary.overpaidPaise > 0
        ? SemanticStatus.pending
        : summary.outstandingPaise == 0
        ? SemanticStatus.completed
        : SemanticStatus.pending;
    final balanceLabel = summary.overpaidPaise > 0
        ? 'Overpaid'
        : summary.outstandingPaise == 0
        ? 'All paid'
        : 'Outstanding';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Financial summary',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              '${summary.kittyName} · ${summary.hasActivity ? 'Selected kitty activity' : 'No financial activity yet'}',
            ),
            const SizedBox(height: 12),
            SemanticStatusChip(status: balanceStatus, label: balanceLabel),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final tiles = <Widget>[
                  _SummaryTile(
                    icon: Icons.account_balance_wallet_outlined,
                    label: 'Net payable',
                    value: Money.fromPaise(summary.netPayablePaise).format(),
                  ),
                  _SummaryTile(
                    icon: Icons.task_alt,
                    label: 'Paid',
                    value: Money.fromPaise(summary.paidPaise).format(),
                  ),
                  _SummaryTile(
                    icon: summary.outstandingPaise == 0
                        ? Icons.check_circle_outline
                        : Icons.pending_outlined,
                    label: 'Outstanding',
                    value: Money.fromPaise(summary.outstandingPaise).format(),
                  ),
                  _SummaryTile(
                    icon: Icons.payments_outlined,
                    label: 'Payout received',
                    value: Money.fromPaise(summary.payoutPaise).format(),
                  ),
                ];
                if (summary.overpaidPaise > 0) {
                  tiles.add(
                    _SummaryTile(
                      icon: Icons.savings_outlined,
                      label: 'Overpaid',
                      value: Money.fromPaise(summary.overpaidPaise).format(),
                    ),
                  );
                }
                if (constraints.maxWidth >= 520) {
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final tile in tiles)
                        SizedBox(
                          width: (constraints.maxWidth - 24) / 3,
                          child: tile,
                        ),
                    ],
                  );
                }
                return Column(
                  children: [
                    for (var index = 0; index < tiles.length; index++) ...[
                      tiles[index],
                      if (index != tiles.length - 1) const SizedBox(height: 8),
                    ],
                  ],
                );
              },
            ),
            if (!summary.hasActivity) ...[
              const SizedBox(height: 12),
              const Text(
                'No installment or payout activity is recorded for this member in this kitty.',
              ),
            ] else if (summary.payoutPaise == 0) ...[
              const SizedBox(height: 12),
              const Text('No payout has been allocated to this member yet.'),
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OverviewHeader extends StatelessWidget {
  const _OverviewHeader({
    required this.title,
    required this.subtitle,
    required this.detail,
  });

  final String title;
  final String subtitle;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(subtitle),
            const SizedBox(height: 4),
            Text(
              detail,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewSection<T> extends StatefulWidget {
  const _OverviewSection({
    required this.title,
    required this.reloadToken,
    required this.load,
    this.onShowAll,
    required this.emptyMessage,
    required this.itemBuilder,
  });

  final String title;
  final int reloadToken;
  final Future<List<T>> Function() load;
  final VoidCallback? onShowAll;
  final String emptyMessage;
  final Widget Function(BuildContext context, T item) itemBuilder;

  @override
  State<_OverviewSection<T>> createState() => _OverviewSectionState<T>();
}

class _OverviewSectionState<T> extends State<_OverviewSection<T>> {
  bool _expanded = false;
  int _visibleCount = 10;

  @override
  void didUpdateWidget(covariant _OverviewSection<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.reloadToken != oldWidget.reloadToken) {
      _visibleCount = 10;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        title: Text(
          widget.title,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        onExpansionChanged: (expanded) {
          setState(() => _expanded = expanded);
        },
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          if (_expanded)
            _OverviewSectionContent<T>(
              key: ValueKey(widget.reloadToken),
              title: widget.title,
              load: widget.load,
              visibleCount: _visibleCount,
              onShowMore: () => setState(() => _visibleCount += 10),
              onShowAll: widget.onShowAll,
              emptyMessage: widget.emptyMessage,
              itemBuilder: widget.itemBuilder,
            ),
        ],
      ),
    );
  }
}

class _OverviewSectionContent<T> extends StatefulWidget {
  const _OverviewSectionContent({
    required this.title,
    required this.load,
    required this.visibleCount,
    required this.onShowMore,
    required this.onShowAll,
    required this.emptyMessage,
    required this.itemBuilder,
    super.key,
  });

  final String title;
  final Future<List<T>> Function() load;
  final int visibleCount;
  final VoidCallback onShowMore;
  final VoidCallback? onShowAll;
  final String emptyMessage;
  final Widget Function(BuildContext context, T item) itemBuilder;

  @override
  State<_OverviewSectionContent<T>> createState() =>
      _OverviewSectionContentState<T>();
}

class _OverviewSectionContentState<T>
    extends State<_OverviewSectionContent<T>> {
  late final Future<List<T>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.load();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<T>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Could not load ${widget.title}: ${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(),
            ),
          );
        }
        final items = snapshot.data!;
        if (items.isEmpty) {
          return Text(widget.emptyMessage);
        }
        return Column(
          children: [
            if (items.length > widget.visibleCount && widget.onShowAll != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: widget.onShowAll,
                  child: const Text('Open full ledger'),
                ),
              ),
            for (final item in items.take(widget.visibleCount))
              widget.itemBuilder(context, item),
            if (items.length > widget.visibleCount) ...[
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: widget.onShowMore,
                  icon: const Icon(Icons.expand_more),
                  label: const Text('Show 10 more'),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

String _kittyModeLabel(KittyMode mode) {
  return switch (mode) {
    KittyMode.luckyDraw => 'Lucky Draw',
    KittyMode.auction => 'Auction',
    KittyMode.retailGold => 'Retail / Gold',
  };
}

String _shareLabel(int shareBasisPoints) {
  final percent = shareBasisPoints / 100;
  return '${percent.toStringAsFixed(percent == percent.roundToDouble() ? 0 : 2)}% share';
}

String _statusLabel(String status) {
  if (status.isEmpty) return 'Unknown status';
  return '${status[0].toUpperCase()}${status.substring(1)}';
}

String _reliabilityLabel(ReliabilityTag tag) {
  return switch (tag) {
    ReliabilityTag.reliable => 'Reliable',
    ReliabilityTag.watch => 'Watch',
    ReliabilityTag.defaulted => 'Defaulted',
  };
}

String _valuationLabel(RetailValuation valuation) {
  if (valuation.cashValuePaise != null) {
    return 'Cash value ${Money.fromPaise(valuation.cashValuePaise!).format()}';
  }
  final rate = valuation.goldRatePaisePerGram;
  final weight = valuation.lockedWeightMilliGrams;
  if (rate != null && weight != null) {
    return 'Gold rate ${Money.fromPaise(rate).format()} per gram · '
        'Locked weight ${(weight / 1000).toStringAsFixed(3)} g';
  }
  return 'Valuation recorded';
}
