import 'package:material_ui/material_ui.dart';

enum SemanticStatus { selected, pending, completed, blocked, neutral }

extension SemanticStatusColors on SemanticStatus {
  Color containerColor(ColorScheme scheme) => switch (this) {
    SemanticStatus.selected => scheme.primaryContainer,
    SemanticStatus.pending => scheme.tertiaryContainer,
    SemanticStatus.completed => const Color(0xFFDFF3E4),
    SemanticStatus.blocked => scheme.errorContainer,
    SemanticStatus.neutral => scheme.surfaceContainerHighest,
  };

  Color foregroundColor(ColorScheme scheme) => switch (this) {
    SemanticStatus.selected => scheme.onPrimaryContainer,
    SemanticStatus.pending => scheme.onTertiaryContainer,
    SemanticStatus.completed => const Color(0xFF246B37),
    SemanticStatus.blocked => scheme.onErrorContainer,
    SemanticStatus.neutral => scheme.onSurfaceVariant,
  };

  IconData get icon => switch (this) {
    SemanticStatus.selected => Icons.check_circle_outline,
    SemanticStatus.pending => Icons.schedule_outlined,
    SemanticStatus.completed => Icons.task_alt,
    SemanticStatus.blocked => Icons.error_outline,
    SemanticStatus.neutral => Icons.info_outline,
  };
}

class SemanticStatusChip extends StatelessWidget {
  const SemanticStatusChip({
    required this.status,
    required this.label,
    super.key,
  });

  final SemanticStatus status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: status.containerColor(scheme),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.icon, size: 16, color: status.foregroundColor(scheme)),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: status.foregroundColor(scheme),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
