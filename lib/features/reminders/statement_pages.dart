import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/platform/device_integrations.dart';
import 'statement_service.dart';

class StatementPage extends StatefulWidget {
  const StatementPage({required this.database, super.key});

  final AppDatabase database;

  @override
  State<StatementPage> createState() => _StatementPageState();
}

class _StatementPageState extends State<StatementPage> {
  late Future<List<Member>> _members;

  @override
  void initState() {
    super.initState();
    _members = widget.database.select(widget.database.members).get();
  }

  Future<void> _share(Member member) async {
    final bytes = await StatementService(
      widget.database,
      DocumentFactory(),
    ).createMemberPassbook(member.id);
    final result = await DeviceShareGateway().shareFile(
      bytes: Uint8List.fromList(bytes),
      fileName: '${member.name.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_')}-passbook.pdf',
      mimeType: 'application/pdf',
      text: 'Read-only member passbook',
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.raw.contains('unavailable')
                ? 'No share target available.'
                : 'Share flow opened.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Member passbooks')),
      body: FutureBuilder<List<Member>>(
        future: _members,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.data!.isEmpty) {
            return const Center(child: Text('No members available.'));
          }
          return ListView(
            children: [
              for (final member in snapshot.data!)
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(member.name),
                  trailing: IconButton(
                    tooltip: 'Share passbook',
                    onPressed: () => _share(member),
                    icon: const Icon(Icons.share_outlined),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
