import 'package:material_ui/material_ui.dart';

import '../../core/domain/money.dart';
import 'dashboard_repository.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({
    required this.repository,
    this.onOpenKitties,
    this.onOpenMembers,
    this.onOpenLedger,
    this.onOpenDraw,
    super.key,
  });

  final DashboardRepository repository;
  final VoidCallback? onOpenKitties;
  final VoidCallback? onOpenMembers;
  final VoidCallback? onOpenLedger;
  final void Function(String kittyId, int cycleNumber)? onOpenDraw;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late Future<DashboardSnapshot> _snapshot;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _snapshot = widget.repository.load();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return RefreshIndicator(
      onRefresh: () async => setState(_reload),
      child: FutureBuilder<DashboardSnapshot>(
        future: _snapshot,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('Could not load dashboard: ${snapshot.error}'),
                ),
              ],
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final data = snapshot.data!;
          final progress = data.monthlyTargetPaise == 0
              ? 0.0
              : (data.monthlyCollectedPaise / data.monthlyTargetPaise).clamp(
                  0.0,
                  1.0,
                );
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              Text(
                'Your kitty overview',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Your records stay on this device.',
                style: Theme.of(context).textTheme.bodyLarge
                    ?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 22),
              if (!data.hasKitties ||
                  !data.hasMembers ||
                  !data.hasSlots ||
                  !data.hasPayments) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Set up your kitty workspace',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 12),
                        _SetupStep(
                          complete: data.hasKitties,
                          title: 'Create a kitty',
                          onTap: widget.onOpenKitties,
                        ),
                        _SetupStep(
                          complete: data.hasMembers && data.hasSlots,
                          title: 'Add and enroll members',
                          onTap: widget.onOpenMembers,
                        ),
                        _SetupStep(
                          complete: data.hasPayments,
                          title: 'Record the first payment',
                          onTap: widget.onOpenLedger,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
              ],
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Monthly collections',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        Money.fromPaise(data.monthlyCollectedPaise).format(),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Collected of ${Money.fromPaise(data.monthlyTargetPaise).format()} target',
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: colors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(8),
                        color: colors.primary,
                        backgroundColor: colors.primaryContainer,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      label: 'Active kitties',
                      value: '${data.activeKitties}',
                      icon: Icons.groups_outlined,
                      onTap: widget.onOpenKitties,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MetricCard(
                      label: 'Overdue dues',
                      value: '${data.overdueDueCount}',
                      icon: Icons.notifications_none,
                      onTap: widget.onOpenLedger,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'Upcoming draws',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              if (data.upcomingDraws.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(18),
                    child: Row(
                      children: [
                        Icon(Icons.event_available_outlined),
                        SizedBox(width: 12),
                        Expanded(child: Text('No upcoming draws')),
                      ],
                    ),
                  ),
                )
              else
                for (final draw in data.upcomingDraws)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.event_outlined),
                      title: Text(draw.kittyName),
                      subtitle: Text(
                        'Cycle ${draw.cycleNumber} · '
                        '${MaterialLocalizations.of(context).formatMediumDate(draw.dueAt)}',
                      ),
                      onTap: widget.onOpenDraw == null
                          ? null
                          : () => widget.onOpenDraw!(
                              draw.kittyId,
                              draw.cycleNumber,
                            ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
    this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: colors.primary),
              const SizedBox(height: 10),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(label, style: TextStyle(color: colors.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }
}

class _SetupStep extends StatelessWidget {
  const _SetupStep({required this.complete, required this.title, this.onTap});

  final bool complete;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        complete ? Icons.check_circle : Icons.radio_button_unchecked,
        color: complete ? colors.primary : colors.onSurfaceVariant,
      ),
      title: Text(title),
      trailing: complete ? null : const Icon(Icons.chevron_right),
      onTap: complete ? null : onTap,
    );
  }
}
