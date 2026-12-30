import 'package:material_ui/material_ui.dart';

import 'dart:async';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';
import '../../core/platform/device_integrations.dart';
import '../backup/profile_export_action.dart';
import '../backup/profile_export_service.dart';
import 'enrollment_pages.dart';
import 'member_kitty_associations_page.dart';
import 'member_model.dart';
import 'member_repository.dart';
import 'member_history_page.dart';
import '../overview/detail_pages.dart';

class MemberListPage extends StatefulWidget {
  const MemberListPage({
    required this.repository,
    required this.contactGateway,
    required this.database,
    super.key,
  });

  final MemberRepository repository;
  final DeviceContactGateway contactGateway;
  final AppDatabase database;

  @override
  State<MemberListPage> createState() => _MemberListPageState();
}

class _MemberListPageState extends State<MemberListPage> {
  late Future<List<MemberRecord>> _members;
  String _search = '';
  Timer? _searchTimer;
  bool _sortByName = true;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _members = widget.repository.getAll();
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

  Future<void> _openForm([MemberRecord? member]) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) =>
            MemberFormPage(repository: widget.repository, existing: member),
      ),
    );
    if (saved == true && mounted) {
      setState(_reload);
    }
  }

  Future<void> _openEnrollment() async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => EnrollmentFormPage(database: widget.database),
      ),
    );
  }

  Future<void> _openHistory(MemberRecord member) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) =>
            MemberHistoryPage(database: widget.database, member: member),
      ),
    );
  }

  Future<void> _openKittyAssociations(MemberRecord member) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => MemberKittyAssociationsPage(
          database: widget.database,
          member: member,
        ),
      ),
    );
  }

  Future<void> _openDetails(MemberRecord member) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) =>
            MemberDetailPage(database: widget.database, member: member),
      ),
    );
  }

  Future<void> _exportProfile(MemberRecord member) async {
    final service = ProfileExportService(widget.database, DocumentFactory());
    final outcome = await ProfileExportAction().export(
      context: context,
      fileName: 'member-${member.name}',
      successMessage: 'Member profile exported.',
      generate: (format) => switch (format) {
        ProfileExportFormat.pdf => service.createMemberPdf(memberId: member.id),
        ProfileExportFormat.excel => service.createMemberWorkbook(
          memberId: member.id,
        ),
      },
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(outcome.message)));
  }

  Future<void> _importContact() async {
    final result = await widget.contactGateway.importContacts();
    if (!mounted) {
      return;
    }
    if (result.status != ContactImportStatus.granted &&
        result.status != ContactImportStatus.limited) {
      final message =
          result.status == ContactImportStatus.permanentlyDenied ||
              result.status == ContactImportStatus.restricted
          ? 'Contact access is unavailable. You can still add a member manually.'
          : 'Contact permission was denied. You can still add a member manually.';
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    if (result.contacts.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('No contacts found.')));
      return;
    }
    final selected = await showDialog<ContactCard>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Choose a contact to import'),
        children: result.contacts
            .map(
              (contact) => SimpleDialogOption(
                onPressed: () => Navigator.pop(context, contact),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(contact.name),
                  subtitle: contact.phone == null ? null : Text(contact.phone!),
                ),
              ),
            )
            .toList(),
      ),
    );
    if (selected != null && mounted) {
      await _openForm(
        MemberRecord(
          id: generateId(),
          name: selected.name,
          phone: selected.phone,
          createdAt: DateTime.now(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Members'),
        actions: [
          IconButton(
            tooltip: 'Enroll a slot',
            onPressed: _openEnrollment,
            icon: const Icon(Icons.add_card_outlined),
          ),
          IconButton(
            tooltip: 'Import from contacts',
            onPressed: _importContact,
            icon: const Icon(Icons.contact_phone_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add-member',
        onPressed: () => _openForm(),
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text('Add member'),
      ),
      body: FutureBuilder<List<MemberRecord>>(
        future: _members,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Could not load members: ${snapshot.error}'),
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final members = snapshot.data!;
          final filtered =
              members.where((member) {
                if (_search.isEmpty) return true;
                final query = _search.toLowerCase();
                return member.name.toLowerCase().contains(query) ||
                    (member.phone ?? '').contains(query);
              }).toList()..sort(
                (left, right) => _sortByName
                    ? left.name.toLowerCase().compareTo(
                        right.name.toLowerCase(),
                      )
                    : right.createdAt.compareTo(left.createdAt),
              );
          if (members.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.people_outline, size: 48),
                    const SizedBox(height: 12),
                    const Text(
                      'No members yet',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text('Add a member to start organizing your group.'),
                  ],
                ),
              ),
            );
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        key: const ValueKey('member-search'),
                        decoration: const InputDecoration(
                          labelText: 'Search members',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                        ),
                        onChanged: _updateSearch,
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
                  child: Center(child: Text('No members match this search.')),
                )
              else
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final member = filtered[index];
                      return Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.person_outline),
                          ),
                          title: Text(member.name),
                          subtitle: Text(member.phone ?? 'No phone number'),
                          onTap: () => _openDetails(member),
                          trailing: PopupMenuButton<String>(
                            onSelected: (action) {
                              if (action == 'edit') {
                                _openForm(member);
                              } else if (action == 'history') {
                                _openHistory(member);
                              } else if (action == 'details') {
                                _openDetails(member);
                              } else if (action == 'enrollments') {
                                _openKittyAssociations(member);
                              } else if (action == 'export') {
                                _exportProfile(member);
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'details',
                                child: Text('View activity'),
                              ),
                              PopupMenuItem(
                                value: 'enrollments',
                                child: Text('Kitty enrollments'),
                              ),
                              PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit member'),
                              ),
                              PopupMenuItem(
                                value: 'history',
                                child: Text('Reliability history'),
                              ),
                              PopupMenuItem(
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
}

class MemberFormPage extends StatefulWidget {
  const MemberFormPage({required this.repository, this.existing, super.key});

  final MemberRepository repository;
  final MemberRecord? existing;

  @override
  State<MemberFormPage> createState() => _MemberFormPageState();
}

class _MemberFormPageState extends State<MemberFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _upiId;
  late final TextEditingController _notes;
  late final TextEditingController _nominee;
  late final TextEditingController _reference;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _name = TextEditingController(text: existing?.name ?? '');
    _phone = TextEditingController(text: existing?.phone ?? '');
    _upiId = TextEditingController(text: existing?.upiId ?? '');
    _notes = TextEditingController(text: existing?.notes ?? '');
    _nominee = TextEditingController(text: existing?.nominee ?? '');
    _reference = TextEditingController(text: existing?.reference ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _upiId.dispose();
    _notes.dispose();
    _nominee.dispose();
    _reference.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) {
      return;
    }
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final existing = widget.existing;
    final member = MemberRecord(
      id: existing?.id ?? generateId(),
      name: _name.text,
      phone: _phone.text,
      upiId: _upiId.text,
      notes: _notes.text,
      nominee: _nominee.text,
      reference: _reference.text,
      createdAt: existing?.createdAt ?? DateTime.now(),
    );
    setState(() => _saving = true);
    try {
      await widget.repository.save(member);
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
    return 'Could not save the member. Please try again.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existing == null ? 'Add member' : 'Edit member'),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              key: const ValueKey('member-name'),
              controller: _name,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter a member name.'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phone,
              decoration: const InputDecoration(
                labelText: 'Phone / WhatsApp',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _upiId,
              decoration: const InputDecoration(
                labelText: 'UPI ID',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nominee,
              decoration: const InputDecoration(
                labelText: 'Nominee',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _reference,
              decoration: const InputDecoration(
                labelText: 'Reference',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notes,
              decoration: const InputDecoration(
                labelText: 'Notes',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: const Text('Save member'),
            ),
          ],
        ),
      ),
    );
  }
}
