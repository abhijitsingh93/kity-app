import 'package:material_ui/material_ui.dart';

import 'kitty_model.dart';
import 'kitty_repository.dart';

Future<bool> confirmAndMarkKittyRedeemed({
  required BuildContext context,
  required KittyRepository repository,
  required KittyRecord kitty,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Mark scheme redeemed?'),
      content: Text('Record ${kitty.name} as redeemed.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Confirm'),
        ),
      ],
    ),
  );
  if (confirmed != true) return false;

  try {
    await repository.markRedeemed(kitty.id, DateTime.now());
    return true;
  } on StateError catch (error) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error.message)));
    }
    return false;
  }
}
