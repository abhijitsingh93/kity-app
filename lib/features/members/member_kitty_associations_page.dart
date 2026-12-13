import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import 'enrollment_pages.dart';
import 'enrollment_repository.dart';
import 'member_model.dart';

class MemberKittyAssociationsPage extends StatefulWidget {
  const MemberKittyAssociationsPage({
    required this.database,
    required this.member,
    super.key,
  });

  final AppDatabase database;
  final MemberRecord member;

  @override
  State<MemberKittyAssociationsPage> createState() =>
      _MemberKittyAssociationsPageState();
}

class _MemberKittyAssociationsPageState
    extends State<MemberKittyAssociationsPage> {
  late Future<List<MemberKittySlotDetails>> _associations;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _associations = EnrollmentRepository(widget.database)
        .getSlotHoldersForMember(widget.member.id);
  }

  Future<void> _enroll() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => EnrollmentFormPage(
          database: widget.database,
          initialMemberId: widget.member.id,
        ),
      ),
    );
    if (saved == true && mounted) {
      setState(_reload);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.member.name} · Kitty enrollments')),
      body: FutureBuilder<List<MemberKittySlotDetails>>(
        future: _associations,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Could not load kitty enrollments: ${snapshot.error}',
                ),
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final associations = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (associations.isEmpty)
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('No kitty enrollments yet'),
                    subtitle: Text(
                      'Add this member to a kitty to get started.',
                    ),
                  ),
                ),
              for (final association in associations)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.groups_outlined),
                    title: Text(
                      '${association.kittyName} · Slot ${association.slotNumber}',
                    ),
                    subtitle: Text(
                      '${_shareLabel(association.shareBasisPoints)} · '
                      '${association.isSlotActive ? 'Active slot' : 'Inactive slot'} · '
                      '${_statusLabel(association.kittyStatus)} kitty',
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _enroll,
                icon: const Icon(Icons.add_card_outlined),
                label: const Text('Enroll in another kitty'),
              ),
            ],
          );
        },
      ),
    );
  }
}

String _statusLabel(String status) {
  if (status.isEmpty) return 'Unknown';
  return '${status[0].toUpperCase()}${status.substring(1)}';
}

String _shareLabel(int shareBasisPoints) {
  final percent = shareBasisPoints / 100;
  final formatted = percent.toStringAsFixed(
    percent == percent.roundToDouble() ? 0 : 2,
  );
  return '$formatted% share';
}
