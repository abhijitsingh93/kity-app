import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/ui/semantic_colors.dart';

class AuditHistoryPage extends StatefulWidget {
  const AuditHistoryPage({required this.database, super.key});

  final AppDatabase database;

  @override
  State<AuditHistoryPage> createState() => _AuditHistoryPageState();
}

class _AuditHistoryPageState extends State<AuditHistoryPage> {
  late Future<List<AuditEntry>> _entries;

  @override
  void initState() {
    super.initState();
    _entries = _load();
  }

  Future<List<AuditEntry>> _load() async {
    final rows = await (widget.database.select(
      widget.database.auditEntries,
    )..orderBy([(entry) => OrderingTerm.desc(entry.createdAt)])).get();
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Audit history')),
      body: FutureBuilder<List<AuditEntry>>(
        future: _entries,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Could not load audit history: ${snapshot.error}'),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.data!.isEmpty) {
            return const Center(child: Text('No sensitive actions recorded.'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final entry in snapshot.data!)
                Builder(
                  builder: (context) {
                    final payload =
                        jsonDecode(entry.payloadJson) as Map<String, dynamic>;
                    final reason = payload['reason']?.toString();
                    final isCorrection =
                        entry.action.contains('correct') ||
                        entry.action.contains('reversed');
                    return Card(
                      child: ListTile(
                        title: Text(entry.action),
                        subtitle: Text(
                          '${entry.entityType} · ${entry.entityId}\n'
                          '${reason == null || reason.isEmpty ? 'No reason recorded' : 'Reason: $reason'}\n'
                          '${DateTime.fromMillisecondsSinceEpoch(entry.createdAt, isUtc: true).toLocal()}',
                        ),
                        isThreeLine: true,
                        trailing: isCorrection
                            ? const SemanticStatusChip(
                                status: SemanticStatus.blocked,
                                label: 'Correction',
                              )
                            : null,
                        onTap: () => showDialog<void>(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text(entry.action),
                            content: SingleChildScrollView(
                              child: Text(
                                const JsonEncoder.withIndent('  ')
                                    .convert(jsonDecode(entry.payloadJson)),
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Close'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}
