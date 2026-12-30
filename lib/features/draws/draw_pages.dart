import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/domain/money.dart';
import '../kitties/kitty_model.dart';
import 'draw_repository.dart';

class DrawCyclesPage extends StatefulWidget {
  const DrawCyclesPage({
    required this.kitty,
    required this.repository,
    this.cycleNumber,
    super.key,
  });

  final KittyRecord kitty;
  final DrawRepository repository;
  final int? cycleNumber;

  @override
  State<DrawCyclesPage> createState() => _DrawCyclesPageState();
}

class _DrawCyclesPageState extends State<DrawCyclesPage> {
  late Future<List<DrawCycleResult>> _cycles;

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

  Future<void> _runRandomDraw(DrawCycleResult cycle) async {
    final candidates = await widget.repository.getEligibleMembers(
      kittyId: widget.kitty.id,
      cycleId: cycle.cycleId,
    );
    if (!mounted) return;
    if (candidates.isEmpty) {
      _showMessage('No eligible members remain for this draw.');
      return;
    }
    final result = await showDialog<DrawCycleResult>(
      context: context,
      barrierDismissible: false,
      builder: (context) => _RandomDrawDialog(
        candidates: candidates,
        selectWinner: () => widget.repository.selectRandomWinner(cycle.cycleId),
      ),
    );
    if (result != null && mounted) _reload();
  }

  Future<void> _selectManualWinner(DrawCycleResult cycle) async {
    final candidates = await widget.repository.getEligibleMembers(
      kittyId: widget.kitty.id,
      cycleId: cycle.cycleId,
    );
    if (!mounted) return;
    if (candidates.isEmpty) {
      _showMessage('No eligible members remain for this draw.');
      return;
    }
    final winner = await _chooseMember(candidates);
    if (winner == null || !mounted) return;
    try {
      await widget.repository.selectManualWinner(
        cycleId: cycle.cycleId,
        memberId: winner.id,
      );
      if (mounted) _reload();
    } on StateError catch (error) {
      _showMessage(error.message.toString());
    } on ArgumentError catch (error) {
      _showMessage(error.message.toString());
    }
  }

  Future<void> _lockResult(DrawCycleResult cycle) async {
    try {
      await widget.repository.lockResult(cycle.cycleId);
      if (mounted) _reload();
    } on StateError catch (error) {
      _showMessage(error.message.toString());
    }
  }

  Future<void> _overrideResult(DrawCycleResult cycle) async {
    final candidates = await widget.repository.getEligibleMembers(
      kittyId: widget.kitty.id,
      cycleId: cycle.cycleId,
    );
    if (!mounted) return;
    if (candidates.isEmpty) {
      _showMessage('No eligible replacement members remain.');
      return;
    }
    final winner = await _chooseMember(candidates);
    if (winner == null || !mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Override draw result?'),
        content: Text(
          'Replace ${cycle.winnerName} with ${winner.name}? '
          'This change will be recorded in the local audit history.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm override'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await widget.repository.overrideWinner(
        cycleId: cycle.cycleId,
        memberId: winner.id,
      );
      if (mounted) _reload();
    } on StateError catch (error) {
      _showMessage(error.message.toString());
    } on ArgumentError catch (error) {
      _showMessage(error.message.toString());
    }
  }

  Future<DrawMember?> _chooseMember(List<DrawMember> candidates) {
    return showDialog<DrawMember>(
      context: context,
      builder: (context) => _WinnerSelectionDialog(candidates: candidates),
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.cycleNumber == null
              ? '${widget.kitty.name} draws'
              : '${widget.kitty.name} · Cycle ${widget.cycleNumber} draw',
        ),
      ),
      body: FutureBuilder<List<DrawCycleResult>>(
        future: _cycles,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Could not load draw cycles: ${snapshot.error}'),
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
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    '${Money.fromPaise(widget.kitty.installmentPaise).format()} '
                    'per slot · winners continue scheduled installments.',
                  ),
                ),
              ),
              for (final cycle in cycles) _cycleCard(context, cycle),
            ],
          );
        },
      ),
    );
  }

  Widget _cycleCard(BuildContext context, DrawCycleResult cycle) {
    final selected = cycle.winnerId != null;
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
            const SizedBox(height: 8),
            if (selected)
              Text(
                'Winner: ${cycle.winnerName}${cycle.isLocked ? ' · Locked' : ''}',
              )
            else
              const Text('Winner not selected'),
            const SizedBox(height: 8),
            if (!selected)
              Wrap(
                spacing: 8,
                children: [
                  FilledButton.tonal(
                    onPressed: () => _runRandomDraw(cycle),
                    child: const Text('Random draw'),
                  ),
                  OutlinedButton(
                    onPressed: () => _selectManualWinner(cycle),
                    child: const Text('Choose manually'),
                  ),
                ],
              )
            else
              Wrap(
                spacing: 8,
                children: [
                  if (!cycle.isLocked)
                    OutlinedButton(
                      onPressed: () => _lockResult(cycle),
                      child: const Text('Lock result'),
                    ),
                  OutlinedButton(
                    onPressed: () => _overrideResult(cycle),
                    child: const Text('Override'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _WinnerSelectionDialog extends StatefulWidget {
  const _WinnerSelectionDialog({required this.candidates});

  final List<DrawMember> candidates;

  @override
  State<_WinnerSelectionDialog> createState() => _WinnerSelectionDialogState();
}

class _WinnerSelectionDialogState extends State<_WinnerSelectionDialog> {
  String? _memberId;

  @override
  void initState() {
    super.initState();
    _memberId = widget.candidates.first.id;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Choose eligible member'),
      content: DropdownButtonFormField<String>(
        initialValue: _memberId,
        items: [
          for (final member in widget.candidates)
            DropdownMenuItem(value: member.id, child: Text(member.name)),
        ],
        onChanged: (id) => setState(() => _memberId = id),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _memberId == null
              ? null
              : () => Navigator.pop(
                  context,
                  widget.candidates.singleWhere(
                    (member) => member.id == _memberId,
                  ),
                ),
          child: const Text('Select winner'),
        ),
      ],
    );
  }
}

class _RandomDrawDialog extends StatefulWidget {
  const _RandomDrawDialog({
    required this.candidates,
    required this.selectWinner,
  });

  final List<DrawMember> candidates;
  final Future<DrawCycleResult> Function() selectWinner;

  @override
  State<_RandomDrawDialog> createState() => _RandomDrawDialogState();
}

class _RandomDrawDialogState extends State<_RandomDrawDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animation;
  String? _error;

  @override
  void initState() {
    super.initState();
    _animation = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat();
    _completeDraw();
  }

  Future<void> _completeDraw() async {
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    try {
      final result = await widget.selectWinner();
      if (mounted) Navigator.pop(context, result);
    } on StateError catch (error) {
      if (mounted) setState(() => _error = error.message.toString());
    } on ArgumentError catch (error) {
      if (mounted) setState(() => _error = error.message.toString());
    }
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Lucky draw'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RotationTransition(
            turns: _animation,
            child: const Icon(Icons.casino_outlined, size: 56),
          ),
          const SizedBox(height: 16),
          if (_error == null)
            _RandomDrawCandidate(candidates: widget.candidates)
          else
            Text('Could not complete the draw. $_error'),
        ],
      ),
      actions: [
        if (_error != null)
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
      ],
    );
  }
}

class _RandomDrawCandidate extends StatefulWidget {
  const _RandomDrawCandidate({required this.candidates});

  final List<DrawMember> candidates;

  @override
  State<_RandomDrawCandidate> createState() => _RandomDrawCandidateState();
}

class _RandomDrawCandidateState extends State<_RandomDrawCandidate> {
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 90), (_) {
      if (!mounted || widget.candidates.isEmpty) return;
      setState(() {
        _index = (_index + 1) % widget.candidates.length;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.candidates.isEmpty) return const SizedBox.shrink();
    return Text(widget.candidates[_index].name);
  }
}
