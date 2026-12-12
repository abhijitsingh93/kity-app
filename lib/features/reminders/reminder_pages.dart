import 'package:material_ui/material_ui.dart';

import '../../core/platform/device_integrations.dart';
import 'reminder_service.dart';

class ReminderPreviewPage extends StatefulWidget {
  const ReminderPreviewPage({super.key});

  @override
  State<ReminderPreviewPage> createState() => _ReminderPreviewPageState();
}

class _ReminderPreviewPageState extends State<ReminderPreviewPage> {
  final _member = TextEditingController(text: 'Member');
  final _kitty = TextEditingController(text: 'My Kitty');
  final _month = TextEditingController(text: 'January');
  final _amount = TextEditingController(text: '1000');
  final _upi = TextEditingController();
  ReminderLanguage _language = ReminderLanguage.english;
  String? _shareResult;

  @override
  void dispose() {
    _member.dispose();
    _kitty.dispose();
    _month.dispose();
    _amount.dispose();
    _upi.dispose();
    super.dispose();
  }

  int _parseRupees() {
    final rupees = int.tryParse(_amount.text);
    return (rupees ?? 0) * 100;
  }

  String get _preview => const ReminderService().template(_language).render(
    memberName: _member.text.trim().isEmpty ? 'Member' : _member.text.trim(),
    kittyName: _kitty.text.trim().isEmpty ? 'My Kitty' : _kitty.text.trim(),
    month: _month.text.trim().isEmpty ? 'this month' : _month.text.trim(),
    duePaise: _parseRupees(),
    upiId: _upi.text,
  );

  Future<void> _share() async {
    final result = await DeviceShareGateway().shareText(text: _preview);
    if (mounted) {
      setState(() {
        _shareResult =
            result.raw.contains('unavailable') ? 'No delivery target available.' : 'Share flow opened.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment reminder')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<ReminderLanguage>(
            initialValue: _language,
            decoration: const InputDecoration(labelText: 'Language'),
            items: const [
              DropdownMenuItem(
                value: ReminderLanguage.english,
                child: Text('English'),
              ),
              DropdownMenuItem(
                value: ReminderLanguage.hinglish,
                child: Text('Hinglish'),
              ),
              DropdownMenuItem(
                value: ReminderLanguage.punjabi,
                child: Text('Punjabi'),
              ),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _language = value);
            },
          ),
          TextField(controller: _member, decoration: const InputDecoration(labelText: 'Member')),
          TextField(controller: _kitty, decoration: const InputDecoration(labelText: 'Kitty')),
          TextField(controller: _month, decoration: const InputDecoration(labelText: 'Month')),
          TextField(
            controller: _amount,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Due amount (₹)'),
          ),
          TextField(controller: _upi, decoration: const InputDecoration(labelText: 'UPI ID (optional)')),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(_preview),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _share,
            icon: const Icon(Icons.share_outlined),
            label: const Text('Share reminder'),
          ),
          if (_shareResult != null) Text(_shareResult!),
        ],
      ),
    );
  }
}
