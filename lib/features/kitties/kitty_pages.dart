import 'package:material_ui/material_ui.dart';

import 'dart:async';
import 'dart:math';

import '../../core/database/app_database.dart';
import '../../core/domain/cycle_schedule.dart';
import '../../core/domain/money.dart';
import '../../core/platform/device_integrations.dart';
import '../backup/profile_export_action.dart';
import '../backup/profile_export_service.dart';
import '../draws/auction_pages.dart';
import '../draws/auction_repository.dart';
import '../draws/draw_pages.dart';
import '../draws/draw_repository.dart';
import '../draws/payout_pages.dart';
import '../draws/payout_repository.dart';
import '../overview/detail_pages.dart';
import 'kitty_model.dart';
import 'kitty_redemption_action.dart';
import 'kitty_repository.dart';

class KittyListPage extends StatefulWidget {
  const KittyListPage({
    required this.database,
    required this.repository,
    required this.auctionRepository,
    required this.drawRepository,
    required this.payoutRepository,
    super.key,
  });

  final AppDatabase database;
  final KittyRepository repository;
  final AuctionRepository auctionRepository;
  final DrawRepository drawRepository;
  final PayoutRepository payoutRepository;

  @override
  State<KittyListPage> createState() => _KittyListPageState();
}

class _KittyListPageState extends State<KittyListPage> {
  late Future<List<KittyRecord>> _kitties;
  String _search = '';
  Timer? _searchTimer;
  String _statusFilter = 'all';
  bool _sortByName = true;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _kitties = widget.repository.getAll();
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    super.dispose();
  }

  void _updateSearch(String value) {
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      setState(() => _search = value.trim());
    });
  }

  Future<void> _exportProfile(KittyRecord kitty) async {
    final service = ProfileExportService(widget.database, DocumentFactory());
    final outcome = await ProfileExportAction().export(
      context: context,
      fileName: 'kitty-${kitty.name}',
      successMessage: 'Kitty profile exported.',
      generate: (format) => switch (format) {
        ProfileExportFormat.pdf => service.createKittyPdf(kittyId: kitty.id),
        ProfileExportFormat.excel => service.createKittyWorkbook(
          kittyId: kitty.id,
        ),
      },
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(outcome.message)));
  }

  Future<void> _openForm([KittyRecord? kitty]) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) =>
            KittyFormPage(repository: widget.repository, existing: kitty),
      ),
    );
    if (saved == true && mounted) {
      setState(_reload);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kitties')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'new-kitty',
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('New kitty'),
      ),
      body: FutureBuilder<List<KittyRecord>>(
        future: _kitties,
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
                      'Could not load kitties: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _reload,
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

          final kitties = snapshot.data!;
          if (kitties.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.groups_outlined, size: 48),
                    const SizedBox(height: 12),
                    const Text(
                      'No kitties yet',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Create a kitty to start organizing your group.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _openForm,
                      icon: const Icon(Icons.add),
                      label: const Text('Create kitty'),
                    ),
                  ],
                ),
              ),
            );
          }

          final filtered =
              kitties.where((kitty) {
                final matchesSearch =
                    _search.isEmpty ||
                    kitty.name.toLowerCase().contains(_search.toLowerCase());
                final matchesStatus = switch (_statusFilter) {
                  'active' => kitty.status == 'active',
                  'completed' =>
                    kitty.status == 'completed' || kitty.status == 'redeemed',
                  _ => true,
                };
                return matchesSearch && matchesStatus;
              }).toList()..sort(
                (left, right) => _sortByName
                    ? left.name.toLowerCase().compareTo(
                        right.name.toLowerCase(),
                      )
                    : right.createdAt.compareTo(left.createdAt),
              );

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: TextField(
                  key: const ValueKey('kitty-search'),
                  decoration: const InputDecoration(
                    labelText: 'Search kitties',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: _updateSearch,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _statusFilter,
                        decoration: const InputDecoration(
                          labelText: 'Status',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'all', child: Text('All')),
                          DropdownMenuItem(
                            value: 'active',
                            child: Text('Active'),
                          ),
                          DropdownMenuItem(
                            value: 'completed',
                            child: Text('Completed'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _statusFilter = value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: _sortByName ? 'Sort by newest' : 'Sort by name',
                      onPressed: () =>
                          setState(() => _sortByName = !_sortByName),
                      icon: const Icon(Icons.sort),
                    ),
                  ],
                ),
              ),
              if (filtered.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text('No kitties match this search or filter.'),
                  ),
                )
              else
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final kitty = filtered[index];
                      return Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.groups_outlined),
                          ),
                          title: Text(
                            kitty.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            '${_modeLabel(kitty.mode)} · ${kitty.cycleCount} cycles · '
                            '${Money.fromPaise(kitty.installmentPaise).format()} per slot'
                            '${kitty.status == 'redeemed' ? ' · Redeemed' : ''}',
                          ),
                          onTap: kitty.mode == KittyMode.luckyDraw
                              ? () => _openDraws(kitty)
                              : kitty.mode == KittyMode.auction
                              ? () => _openAuctions(kitty)
                              : () => _openDetails(kitty),
                          trailing: PopupMenuButton<String>(
                            onSelected: (action) {
                              if (action == 'edit') {
                                _openForm(kitty);
                              } else if (action == 'redeem') {
                                _markRedeemed(kitty);
                              } else if (action == 'payouts') {
                                _openPayouts(kitty);
                              } else if (action == 'details') {
                                _openDetails(kitty);
                              } else if (action == 'delete') {
                                _deleteKitty(kitty);
                              } else if (action == 'export') {
                                _exportProfile(kitty);
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'details',
                                child: Text('View details'),
                              ),
                              const PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit kitty'),
                              ),
                              if (kitty.mode == KittyMode.retailGold &&
                                  kitty.status != 'redeemed')
                                const PopupMenuItem(
                                  value: 'redeem',
                                  child: Text('Mark redeemed'),
                                ),
                              if (kitty.mode != KittyMode.retailGold)
                                const PopupMenuItem(
                                  value: 'payouts',
                                  child: Text('View payouts'),
                                ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete kitty'),
                              ),
                              const PopupMenuItem(
                                value: 'export',
                                child: Text('Export profile'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _openDraws(KittyRecord kitty) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) =>
            DrawCyclesPage(kitty: kitty, repository: widget.drawRepository),
      ),
    );
  }

  Future<void> _openAuctions(KittyRecord kitty) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => AuctionCyclesPage(
          kitty: kitty,
          repository: widget.auctionRepository,
        ),
      ),
    );
  }

  Future<void> _openPayouts(KittyRecord kitty) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) =>
            PayoutCyclesPage(kitty: kitty, repository: widget.payoutRepository),
      ),
    );
  }

  Future<void> _openDetails(KittyRecord kitty) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) =>
            KittyDetailPage(database: widget.database, kitty: kitty),
      ),
    );
  }

  Future<void> _deleteKitty(KittyRecord kitty) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete kitty?'),
        content: Text(
          'Delete ${kitty.name} and its local financial records? This action is audited.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      try {
        await widget.repository.deleteConfirmed(kitty.id);
        if (mounted) setState(_reload);
      } on ArgumentError catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(error.message.toString())));
        }
      }
    }
  }

  Future<void> _markRedeemed(KittyRecord kitty) async {
    final redeemed = await confirmAndMarkKittyRedeemed(
      context: context,
      repository: widget.repository,
      kitty: kitty,
    );
    if (redeemed && mounted) {
      setState(_reload);
    }
  }
}

class KittyFormPage extends StatefulWidget {
  const KittyFormPage({required this.repository, this.existing, super.key});

  final KittyRepository repository;
  final KittyRecord? existing;

  @override
  State<KittyFormPage> createState() => _KittyFormPageState();
}

class _KittyFormPageState extends State<KittyFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _amountController;
  late final TextEditingController _cycleCountController;
  late final TextEditingController _commissionController;
  late final TextEditingController _graceDaysController;
  late final TextEditingController _lateFeeController;
  late final TextEditingController _bonusController;
  String _lateFeeKind = '';
  KittyMode _mode = KittyMode.luckyDraw;
  CycleFrequency _frequency = CycleFrequency.monthly;
  DividendBasis _dividendBasis = DividendBasis.members;
  DividendDisposition _dividendDisposition =
      DividendDisposition.nextInstallment;
  RetailBonusKind _retailBonusKind = RetailBonusKind.freeInstallment;
  RedemptionMode _redemptionMode = RedemptionMode.cashValue;
  DateTime _firstDueDate = DateTime.now();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _nameController = TextEditingController(text: existing?.name ?? '');
    _amountController = TextEditingController(
      text: existing == null
          ? ''
          : _formatPaiseInput(existing.installmentPaise),
    );
    _cycleCountController = TextEditingController(
      text: (existing?.cycleCount ?? 12).toString(),
    );
    _commissionController = TextEditingController(
      text: existing?.commissionBasisPoints == null
          ? ''
          : _formatDecimalInput(existing!.commissionBasisPoints!),
    );
    _graceDaysController = TextEditingController(
      text: (existing?.graceDays ?? 0).toString(),
    );
    _lateFeeKind = existing?.lateFeeKind ?? '';
    _lateFeeController = TextEditingController(
      text: switch (_lateFeeKind) {
        'fixed' => _formatPaiseInput(existing!.lateFeePaise!),
        'percentage' => _formatDecimalInput(existing!.lateFeeBasisPoints!),
        _ => '',
      },
    );
    _bonusController = TextEditingController(
      text: existing?.retailBonusValue == null
          ? ''
          : _formatDecimalInput(existing!.retailBonusValue!),
    );
    _mode = existing?.mode ?? KittyMode.luckyDraw;
    _frequency = existing?.frequency ?? CycleFrequency.monthly;
    _dividendBasis = existing?.dividendBasis ?? DividendBasis.members;
    _dividendDisposition =
        existing?.dividendDisposition ?? DividendDisposition.nextInstallment;
    _retailBonusKind =
        existing?.retailBonusKind ?? RetailBonusKind.freeInstallment;
    _redemptionMode = existing?.redemptionMode ?? RedemptionMode.cashValue;
    _firstDueDate = existing?.firstDueDate ?? DateTime.now();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _cycleCountController.dispose();
    _commissionController.dispose();
    _graceDaysController.dispose();
    _lateFeeController.dispose();
    _bonusController.dispose();
    super.dispose();
  }

  Future<void> _chooseFirstDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _firstDueDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _firstDueDate = DateTime(picked.year, picked.month, picked.day);
      });
    }
  }

  Future<void> _save() async {
    if (_saving) {
      return;
    }
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final amountPaise = _parseDecimal(_amountController.text);
    final cycleCount = int.tryParse(_cycleCountController.text.trim());
    final commissionBasisPoints = _commissionController.text.trim().isEmpty
        ? null
        : _parseDecimal(_commissionController.text);
    final graceDays = int.tryParse(_graceDaysController.text.trim());
    final lateFeeValue = _lateFeeController.text.trim().isEmpty
        ? null
        : _parseDecimal(_lateFeeController.text);
    final bonusValue = _bonusController.text.trim().isEmpty
        ? 0
        : _parseDecimal(_bonusController.text);

    if (amountPaise == null || cycleCount == null || graceDays == null) {
      return;
    }
    if (_commissionController.text.trim().isNotEmpty &&
        commissionBasisPoints == null) {
      return;
    }
    if (_bonusController.text.trim().isNotEmpty && bonusValue == null) {
      return;
    }
    if (_lateFeeController.text.trim().isNotEmpty && lateFeeValue == null) {
      return;
    }

    final existing = widget.existing;
    final kitty = KittyRecord(
      id: existing?.id ?? _newId(),
      name: _nameController.text,
      mode: _mode,
      installmentPaise: amountPaise,
      cycleCount: cycleCount,
      frequency: _frequency,
      firstDueDate: _firstDueDate,
      graceDays: graceDays,
      lateFeeKind: _lateFeeKind.isEmpty ? null : _lateFeeKind,
      lateFeePaise: _lateFeeKind == 'fixed' ? lateFeeValue : null,
      lateFeeBasisPoints: _lateFeeKind == 'percentage' ? lateFeeValue : null,
      createdAt: existing?.createdAt ?? DateTime.now(),
      status: existing?.status ?? 'active',
      redeemedAt: existing?.redeemedAt,
      commissionBasisPoints: commissionBasisPoints,
      dividendBasis: _mode == KittyMode.auction ? _dividendBasis : null,
      dividendDisposition: _mode == KittyMode.auction
          ? _dividendDisposition
          : null,
      retailBonusKind: _mode == KittyMode.retailGold ? _retailBonusKind : null,
      retailBonusValue: _mode == KittyMode.retailGold ? bonusValue : null,
      redemptionMode: _mode == KittyMode.retailGold ? _redemptionMode : null,
    );
    final validationError = kitty.validate();
    if (validationError != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(validationError)));
      return;
    }

    setState(() => _saving = true);
    try {
      await widget.repository.save(kitty);
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } on Object catch (error) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(_saveErrorMessage(error))));
      }
    }
  }

  String _saveErrorMessage(Object error) {
    if (error is ArgumentError) {
      return error.message.toString();
    }
    if (error is StateError) {
      return error.message;
    }
    return 'Could not save the kitty. Please try again.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existing == null ? 'Create kitty' : 'Edit kitty'),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              children: [
                Text(
                  'Basics',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const ValueKey('kitty-name'),
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Kitty name',
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter a kitty name.'
                      : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<KittyMode>(
                  initialValue: _mode,
                  decoration: const InputDecoration(
                    labelText: 'Kitty type',
                    border: OutlineInputBorder(),
                  ),
                  items: KittyMode.values
                      .map(
                        (mode) => DropdownMenuItem(
                          value: mode,
                          child: Text(_modeLabel(mode)),
                        ),
                      )
                      .toList(),
                  onChanged: _saving
                      ? null
                      : (mode) {
                          if (mode != null) {
                            setState(() => _mode = mode);
                          }
                        },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const ValueKey('installment-amount'),
                  controller: _amountController,
                  decoration: const InputDecoration(
                    labelText: 'Installment amount (₹)',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) =>
                      _parseDecimal(value ?? '') == null ||
                          _parseDecimal(value ?? '')! <= 0
                      ? 'Enter an amount greater than ₹0.00.'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const ValueKey('cycle-count'),
                  controller: _cycleCountController,
                  decoration: const InputDecoration(
                    labelText: 'Number of cycles',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    final count = int.tryParse(value?.trim() ?? '');
                    return count == null || count < 1
                        ? 'Enter at least one cycle.'
                        : null;
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  'Schedule',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<CycleFrequency>(
                  initialValue: _frequency,
                  decoration: const InputDecoration(
                    labelText: 'Frequency',
                    border: OutlineInputBorder(),
                  ),
                  items: CycleFrequency.values
                      .map(
                        (frequency) => DropdownMenuItem(
                          value: frequency,
                          child: Text(_frequencyLabel(frequency)),
                        ),
                      )
                      .toList(),
                  onChanged: _saving
                      ? null
                      : (frequency) {
                          if (frequency != null) {
                            setState(() => _frequency = frequency);
                          }
                        },
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _saving ? null : _chooseFirstDueDate,
                  icon: const Icon(Icons.calendar_today_outlined),
                  label: Text(
                    'First due: ${MaterialLocalizations.of(context).formatMediumDate(_firstDueDate)}',
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Fees',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _commissionController,
                  decoration: const InputDecoration(
                    labelText: 'Organizer commission (%) · optional',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return null;
                    }
                    final basisPoints = _parseDecimal(value);
                    return basisPoints == null ||
                            basisPoints < 0 ||
                            basisPoints > 10000
                        ? 'Enter a percentage from 0 to 100.'
                        : null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const ValueKey('grace-days'),
                  controller: _graceDaysController,
                  decoration: const InputDecoration(
                    labelText: 'Grace period (days)',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    final days = int.tryParse(value?.trim() ?? '');
                    return days == null || days < 0
                        ? 'Enter zero or more days.'
                        : null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  key: const ValueKey('late-fee-kind'),
                  initialValue: _lateFeeKind,
                  decoration: const InputDecoration(
                    labelText: 'Late fee rule',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: '', child: Text('No late fee')),
                    DropdownMenuItem(
                      value: 'fixed',
                      child: Text('Fixed amount'),
                    ),
                    DropdownMenuItem(
                      value: 'percentage',
                      child: Text('Percentage of installment'),
                    ),
                  ],
                  onChanged: _saving
                      ? null
                      : (kind) {
                          if (kind != null) {
                            setState(() {
                              _lateFeeKind = kind;
                              _lateFeeController.clear();
                            });
                          }
                        },
                ),
                if (_lateFeeKind.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const ValueKey('late-fee-value'),
                    controller: _lateFeeController,
                    decoration: InputDecoration(
                      labelText: _lateFeeKind == 'fixed'
                          ? 'Late fee amount (₹)'
                          : 'Late fee percentage (%)',
                      border: const OutlineInputBorder(),
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) {
                      if (_lateFeeKind.isEmpty) return null;
                      if (value == null || value.trim().isEmpty) {
                        return 'Enter the late fee value.';
                      }
                      final amount = _parseDecimal(value);
                      if (amount == null || amount < 0) {
                        return 'Enter a valid non-negative value.';
                      }
                      if (_lateFeeKind == 'percentage' && amount > 10000) {
                        return 'Percentage cannot exceed 100.';
                      }
                      return null;
                    },
                  ),
                ],
                if (_mode == KittyMode.auction) ...[
                  const SizedBox(height: 24),
                  Text(
                    'Auction settings',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<DividendBasis>(
                    initialValue: _dividendBasis,
                    decoration: const InputDecoration(
                      labelText: 'Dividend basis',
                      border: OutlineInputBorder(),
                    ),
                    items: DividendBasis.values
                        .map(
                          (basis) => DropdownMenuItem(
                            value: basis,
                            child: Text(
                              basis == DividendBasis.members
                                  ? 'Per person'
                                  : 'Per slot',
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (basis) {
                      if (basis != null) {
                        setState(() => _dividendBasis = basis);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<DividendDisposition>(
                    initialValue: _dividendDisposition,
                    decoration: const InputDecoration(
                      labelText: 'Dividend disposition',
                      border: OutlineInputBorder(),
                    ),
                    items: DividendDisposition.values
                        .map(
                          (disposition) => DropdownMenuItem(
                            value: disposition,
                            child: Text(
                              disposition == DividendDisposition.nextInstallment
                                  ? 'Credit next installment'
                                  : 'Distribute separately',
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (disposition) {
                      if (disposition != null) {
                        setState(() => _dividendDisposition = disposition);
                      }
                    },
                  ),
                ],
                if (_mode == KittyMode.retailGold) ...[
                  const SizedBox(height: 24),
                  Text(
                    'Retail / Gold settings',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<RetailBonusKind>(
                    initialValue: _retailBonusKind,
                    decoration: const InputDecoration(
                      labelText: 'Organizer bonus',
                      border: OutlineInputBorder(),
                    ),
                    items: RetailBonusKind.values
                        .map(
                          (kind) => DropdownMenuItem(
                            value: kind,
                            child: Text(_retailBonusLabel(kind)),
                          ),
                        )
                        .toList(),
                    onChanged: (kind) {
                      if (kind != null) {
                        setState(() => _retailBonusKind = kind);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  if (_retailBonusKind != RetailBonusKind.freeInstallment)
                    TextFormField(
                      controller: _bonusController,
                      decoration: InputDecoration(
                        labelText:
                            _retailBonusKind == RetailBonusKind.bonusPercent
                            ? 'Bonus percentage (%)'
                            : 'Bonus amount (₹)',
                        border: const OutlineInputBorder(),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: (value) {
                        if (_mode != KittyMode.retailGold ||
                            _retailBonusKind ==
                                RetailBonusKind.freeInstallment) {
                          return null;
                        }
                        return _parseDecimal(value ?? '') == null
                            ? 'Enter a valid bonus.'
                            : null;
                      },
                    ),
                  if (_retailBonusKind != RetailBonusKind.freeInstallment)
                    const SizedBox(height: 16),
                  DropdownButtonFormField<RedemptionMode>(
                    initialValue: _redemptionMode,
                    decoration: const InputDecoration(
                      labelText: 'Redemption valuation',
                      border: OutlineInputBorder(),
                    ),
                    items: RedemptionMode.values
                        .map(
                          (mode) => DropdownMenuItem(
                            value: mode,
                            child: Text(
                              mode == RedemptionMode.cashValue
                                  ? 'Cash value'
                                  : 'Gold weight locked by installment',
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (mode) {
                      if (mode != null) {
                        setState(() => _redemptionMode = mode);
                      }
                    },
                  ),
                ],
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _saving ? null : _save,
                  child: Text(
                    widget.existing == null ? 'Create kitty' : 'Save changes',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _formatPaiseInput(int paise) {
  final rupees = paise ~/ 100;
  final remainder = paise % 100;
  return remainder == 0
      ? rupees.toString()
      : '$rupees.${remainder.toString().padLeft(2, '0')}';
}

String _formatDecimalInput(int hundredths) {
  final integer = hundredths ~/ 100;
  final remainder = hundredths % 100;
  return remainder == 0
      ? integer.toString()
      : '$integer.${remainder.toString().padLeft(2, '0')}';
}

int? _parseDecimal(String text) {
  final normalized = text.trim();
  if (!RegExp(r'^\d+(?:\.\d{1,2})?$').hasMatch(normalized)) {
    return null;
  }
  final parts = normalized.split('.');
  final whole = int.tryParse(parts.first);
  if (whole == null) {
    return null;
  }
  final fraction = parts.length == 1
      ? 0
      : int.parse(parts.last.padRight(2, '0'));
  return whole * 100 + fraction;
}

String _modeLabel(KittyMode mode) {
  return switch (mode) {
    KittyMode.luckyDraw => 'Lucky Draw',
    KittyMode.auction => 'Auction / Bidding',
    KittyMode.retailGold => 'Retail / Gold',
  };
}

String _frequencyLabel(CycleFrequency frequency) {
  return switch (frequency) {
    CycleFrequency.weekly => 'Weekly',
    CycleFrequency.biWeekly => 'Bi-weekly',
    CycleFrequency.monthly => 'Monthly',
  };
}

String _retailBonusLabel(RetailBonusKind kind) {
  return switch (kind) {
    RetailBonusKind.freeInstallment => 'Free installment',
    RetailBonusKind.bonusPercent => 'Bonus percentage',
    RetailBonusKind.bonusAmount => 'Bonus amount',
  };
}

String _newId() {
  final random = Random.secure();
  return List<String>.generate(
    16,
    (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    growable: false,
  ).join();
}
