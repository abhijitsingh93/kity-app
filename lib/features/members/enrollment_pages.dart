import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/money.dart';
import '../kitties/kitty_model.dart';
import '../kitties/kitty_repository.dart';
import 'enrollment_repository.dart';
import 'member_model.dart';
import 'member_repository.dart';

class EnrollmentFormPage extends StatefulWidget {
  const EnrollmentFormPage({
    required this.database,
    this.initialMemberId,
    this.initialKittyId,
    super.key,
  });

  final AppDatabase database;
  final String? initialMemberId;
  final String? initialKittyId;

  @override
  State<EnrollmentFormPage> createState() => _EnrollmentFormPageState();
}

class _EnrollmentFormPageState extends State<EnrollmentFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final Future<List<KittyRecord>> _kitties;
  late final Future<List<MemberRecord>> _members;
  final _slotNumber = TextEditingController();
  late final List<_HolderDraft> _holders;
  String? _kittyId;
  bool _saving = false;
  bool _slotNumberLoading = false;
  bool _slotNumberInitialized = false;
  int _slotNumberRequest = 0;

  @override
  void initState() {
    super.initState();
    _holders = [_HolderDraft(memberId: widget.initialMemberId)];
    _kitties = KittyRepository(widget.database).getAll();
    _members = MemberRepository(widget.database).getAll();
  }

  @override
  void dispose() {
    _slotNumber.dispose();
    for (final holder in _holders) {
      holder.dispose();
    }
    super.dispose();
  }

  Future<void> _refreshSlotNumber(String kittyId) async {
    final request = ++_slotNumberRequest;
    setState(() {
      _slotNumberLoading = true;
      _slotNumber.clear();
    });

    try {
      final nextNumber = await EnrollmentRepository(widget.database)
          .getNextSlotNumber(kittyId);
      if (!mounted || request != _slotNumberRequest || _kittyId != kittyId) {
        return;
      }
      setState(() {
        _slotNumber.text = nextNumber.toString();
        _slotNumberLoading = false;
      });
    } on Object {
      if (!mounted || request != _slotNumberRequest || _kittyId != kittyId) {
        return;
      }
      setState(() => _slotNumberLoading = false);
    }
  }

  Future<void> _save(List<MemberRecord> members) async {
    if (_saving) {
      return;
    }
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final kittyId = _kittyId;
    final slotNumber = int.tryParse(_slotNumber.text.trim());
    if (kittyId == null || slotNumber == null) {
      return;
    }
    final holders = <SlotHolderInput>[];
    for (final holder in _holders) {
      final memberId = holder.memberId;
      final share = _parseShareBasisPoints(holder.share.text);
      if (memberId == null || share == null) {
        return;
      }
      holders.add(SlotHolderInput(memberId: memberId, shareBasisPoints: share));
    }

    setState(() => _saving = true);
    try {
      await EnrollmentRepository(
        widget.database,
      ).createSlot(kittyId: kittyId, slotNumber: slotNumber, holders: holders);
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
    return 'Could not create the enrollment. Please try again.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enroll a slot')),
      body: FutureBuilder<List<KittyRecord>>(
        future: _kitties,
        builder: (context, kittySnapshot) {
          if (kittySnapshot.hasError) {
            return _ErrorMessage(error: kittySnapshot.error!);
          }
          if (!kittySnapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (kittySnapshot.data!.isEmpty) {
            return const Center(
              child: Text('Create a kitty before enrolling.'),
            );
          }
          _kittyId ??=
              widget.initialKittyId != null &&
                  kittySnapshot.data!.any(
                    (kitty) => kitty.id == widget.initialKittyId,
                  )
              ? widget.initialKittyId
              : kittySnapshot.data!.first.id;
          if (!_slotNumberInitialized) {
            _slotNumberInitialized = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              final kittyId = _kittyId;
              if (mounted && kittyId != null) {
                _refreshSlotNumber(kittyId);
              }
            });
          }
          return FutureBuilder<List<MemberRecord>>(
            future: _members,
            builder: (context, memberSnapshot) {
              if (memberSnapshot.hasError) {
                return _ErrorMessage(error: memberSnapshot.error!);
              }
              if (!memberSnapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final members = memberSnapshot.data!;
              if (members.isEmpty) {
                return const Center(
                  child: Text('Add a member before creating an enrollment.'),
                );
              }
              return Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    DropdownButtonFormField<String>(
                      key: const ValueKey('enrollment-kitty'),
                      initialValue: _kittyId,
                      decoration: const InputDecoration(
                        labelText: 'Kitty',
                        border: OutlineInputBorder(),
                      ),
                      items: kittySnapshot.data!
                          .map(
                            (kitty) => DropdownMenuItem(
                              value: kitty.id,
                              child: Text(kitty.name),
                            ),
                          )
                          .toList(),
                      onChanged: _saving
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() => _kittyId = value);
                              _refreshSlotNumber(value);
                            },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      key: const ValueKey('enrollment-slot-number'),
                      controller: _slotNumber,
                      enabled: false,
                      decoration: const InputDecoration(
                        labelText: 'Slot / ticket number',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Slot holders',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    for (var index = 0; index < _holders.length; index++)
                      _holderFields(index, members),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: _saving
                            ? null
                            : () =>
                                  setState(() => _holders.add(_HolderDraft())),
                        icon: const Icon(Icons.person_add_alt_1),
                        label: const Text('Add another holder'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _InstallmentPreview(
                      database: widget.database,
                      kittyId: _kittyId,
                      holders: _holders,
                      members: members,
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed:
                          _saving ||
                              _slotNumberLoading ||
                              int.tryParse(_slotNumber.text.trim()) == null
                          ? null
                          : () => _save(members),
                      child: const Text('Create slot'),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _holderFields(int index, List<MemberRecord> members) {
    final holder = _holders[index];
    final availableMembers = members
        .where(
          (member) =>
              member.id == holder.memberId ||
              !_holders.any((other) => other.memberId == member.id),
        )
        .toList(growable: false);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final fields = <Widget>[
            DropdownButtonFormField<String>(
              key: ValueKey('enrollment-holder-$index'),
              initialValue: holder.memberId,
              decoration: InputDecoration(
                labelText: 'Holder ${index + 1}',
                border: const OutlineInputBorder(),
              ),
              items: availableMembers
                  .map(
                    (member) => DropdownMenuItem(
                      value: member.id,
                      child: Text(member.name),
                    ),
                  )
                  .toList(),
              validator: (value) => value == null ? 'Select a member.' : null,
              onChanged: _saving
                  ? null
                  : (value) => setState(() => holder.memberId = value),
            ),
            TextFormField(
              controller: holder.share,
              decoration: const InputDecoration(
                labelText: 'Share %',
                border: OutlineInputBorder(),
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (value) {
                final share = _parseShareBasisPoints(value ?? '');
                return share == null || share <= 0 || share > 10000
                    ? 'Enter 0–100%.'
                    : null;
              },
            ),
          ];
          if (constraints.maxWidth < 420) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                fields[0],
                const SizedBox(height: 10),
                fields[1],
                if (_holders.length > 1)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _saving
                          ? null
                          : () {
                              setState(() => _holders.removeAt(index));
                              holder.dispose();
                            },
                      icon: const Icon(Icons.remove_circle_outline),
                      label: const Text('Remove holder'),
                    ),
                  ),
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: fields[0]),
              const SizedBox(width: 10),
              Expanded(flex: 2, child: fields[1]),
              if (_holders.length > 1)
                IconButton(
                  tooltip: 'Remove holder',
                  onPressed: _saving
                      ? null
                      : () {
                          setState(() => _holders.removeAt(index));
                          holder.dispose();
                        },
                  icon: const Icon(Icons.remove_circle_outline),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _InstallmentPreview extends StatefulWidget {
  const _InstallmentPreview({
    required this.database,
    required this.kittyId,
    required this.holders,
    required this.members,
  });

  final AppDatabase database;
  final String? kittyId;
  final List<_HolderDraft> holders;
  final List<MemberRecord> members;

  @override
  State<_InstallmentPreview> createState() => _InstallmentPreviewState();
}

class _InstallmentPreviewState extends State<_InstallmentPreview> {
  Future<KittyRecord?>? _kittyFuture;
  String? _loadedKittyId;

  @override
  void didUpdateWidget(covariant _InstallmentPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.kittyId != oldWidget.kittyId) {
      _loadedKittyId = null;
      _kittyFuture = null;
    }
  }

  Future<KittyRecord?> _loadKitty(String id) {
    if (_loadedKittyId == id && _kittyFuture != null) {
      return _kittyFuture!;
    }
    _loadedKittyId = id;
    _kittyFuture = KittyRepository(widget.database).findById(id);
    return _kittyFuture!;
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.kittyId;
    if (id == null) {
      return const SizedBox.shrink();
    }
    return FutureBuilder<KittyRecord?>(
      future: _loadKitty(id),
      builder: (context, snapshot) {
        final kitty = snapshot.data;
        if (kitty == null) {
          return const SizedBox.shrink();
        }
        final percentages = widget.holders
            .map((holder) => _parseShareBasisPoints(holder.share.text))
            .toList(growable: false);
        if (percentages.any((share) => share == null || share <= 0)) {
          return const SizedBox.shrink();
        }
        final totalShare = percentages.fold<int>(
          0,
          (total, share) => total + share!,
        );
        if (totalShare != 10000) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Holder shares must total 100%.'),
            ),
          );
        }
        final shares = calculateInstallmentShares(
          amountPaise: kitty.installmentPaise,
          holders: [
            for (var i = 0; i < widget.holders.length; i++)
              SlotHolderInput(
                memberId: widget.holders[i].memberId ?? 'holder-$i',
                shareBasisPoints: percentages[i]!,
              ),
          ],
        );
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Installment split',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final share in shares)
                  Text(
                    '${_holderName(share.memberId)}: '
                    '${Money.fromPaise(share.amountPaise).format()}',
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _holderName(String memberId) {
    return widget.members
            .where((member) => member.id == memberId)
            .map((member) => member.name)
            .firstOrNull ??
        memberId;
  }
}

class _HolderDraft {
  _HolderDraft({String sharePercent = '100', this.memberId})
    : share = TextEditingController(text: sharePercent);

  String? memberId;
  final TextEditingController share;

  void dispose() => share.dispose();
}

class _ErrorMessage extends StatelessWidget {
  const _ErrorMessage({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Could not load enrollment data: $error'));
  }
}

int? _parseShareBasisPoints(String text) {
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
      : int.tryParse(parts.last.padRight(2, '0'));
  if (fraction == null) {
    return null;
  }
  return whole * 100 + fraction;
}
