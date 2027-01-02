import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/platform/device_integrations.dart';
import 'statement_service.dart';

typedef PassbookGenerator = Future<List<int>> Function(String memberId);
typedef PassbookSharer = Future<String> Function({
  required Uint8List bytes,
  required String fileName,
  required String mimeType,
  required String text,
});

class StatementPage extends StatefulWidget {
  const StatementPage({
    required this.database,
    this.passbookGenerator,
    this.passbookSharer,
    super.key,
  });

  final AppDatabase database;
  final PassbookGenerator? passbookGenerator;
  final PassbookSharer? passbookSharer;

  @override
  State<StatementPage> createState() => _StatementPageState();
}

class _StatementPageState extends State<StatementPage> {
  late Future<List<Member>> _members;
  bool _sharing = false;

  @override
  void initState() {
    super.initState();
    _members = widget.database.select(widget.database.members).get();
  }

  Future<void> _share(Member member) async {
    if (_sharing) return;
    setState(() => _sharing = true);
    try {
      final bytes =
          await (widget.passbookGenerator?.call(member.id) ??
              StatementService(
                widget.database,
                DocumentFactory(),
              ).createMemberPassbook(member.id));
      if (!mounted) return;
      final fileName =
          '${member.name.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_')}-passbook.pdf';
      final result =
          await (widget.passbookSharer?.call(
                bytes: Uint8List.fromList(bytes),
                fileName: fileName,
                mimeType: 'application/pdf',
                text: 'Read-only member passbook',
              ) ??
              DeviceShareGateway()
                  .shareFile(
                    bytes: Uint8List.fromList(bytes),
                    fileName: fileName,
                    mimeType: 'application/pdf',
                    text: 'Read-only member passbook',
                  )
                  .then((value) => value.raw));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.toLowerCase().contains('unavailable')
                ? 'No share target available.'
                : 'Share flow opened.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Passbook share failed: $error')));
    } finally {
      if (mounted) setState(() => _sharing = false);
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
                  onTap: _sharing ? null : () => _share(member),
                  trailing: IconButton(
                    tooltip: 'Share passbook',
                    onPressed: _sharing ? null : () => _share(member),
                    icon: _sharing
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.share_outlined),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
