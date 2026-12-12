import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import 'member_model.dart';
import 'member_reliability_repository.dart';

class MemberHistoryPage extends StatefulWidget {
  const MemberHistoryPage({
    required this.database,
    required this.member,
    super.key,
  });

  final AppDatabase database;
  final MemberRecord member;

  @override
  State<MemberHistoryPage> createState() => _MemberHistoryPageState();
}

class _MemberHistoryPageState extends State<MemberHistoryPage> {
  late Future<List<MemberReliabilityRecord>> _history;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _history = MemberReliabilityRepository(widget.database)
        .getForMember(widget.member.id);
  }

  Future<void> _addTag() async {
    ReliabilityTag selectedTag = ReliabilityTag.reliable;
    String? note;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text('Reliability tag for ${widget.member.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<ReliabilityTag>(
                initialValue: selectedTag,
                items: ReliabilityTag.values
                    .map(
                      (tag) => DropdownMenuItem(
                        value: tag,
                        child: Text(_tagLabel(tag)),
                      ),
                    )
                    .toList(),
                onChanged: (tag) {
                  if (tag != null) {
                    setDialogState(() => selectedTag = tag);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                decoration: const InputDecoration(labelText: 'Note (optional)'),
                onChanged: (value) => note = value,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Save tag'),
            ),
          ],
        ),
      ),
    );
    if (confirmed == true) {
      await MemberReliabilityRepository(widget.database)
          .record(memberId: widget.member.id, tag: selectedTag, note: note);
      if (mounted) {
        setState(_reload);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.member.name} history')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addTag,
        icon: const Icon(Icons.bookmark_add_outlined),
        label: const Text('Add reliability tag'),
      ),
      body: FutureBuilder<List<MemberReliabilityRecord>>(
        future: _history,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Could not load history: ${snapshot.error}'),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final records = snapshot.data!;
          if (records.isEmpty) {
            return const Center(
              child: Text('No reliability history recorded.'),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            itemCount: records.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final record = records[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.history),
                  title: Text(_tagLabel(record.tag)),
                  subtitle: Text(
                    [
                      if (record.kittyId != null) 'Kitty ${record.kittyId}',
                      if (record.note?.isNotEmpty == true) record.note!,
                      MaterialLocalizations.of(context)
                          .formatMediumDate(record.createdAt),
                    ].join(' · '),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

String _tagLabel(ReliabilityTag tag) {
  return switch (tag) {
    ReliabilityTag.reliable => 'Reliable',
    ReliabilityTag.watch => 'Watch',
    ReliabilityTag.defaulted => 'Defaulted',
  };
}
