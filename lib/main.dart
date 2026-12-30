import 'package:material_ui/material_ui.dart';

import 'core/database/app_database.dart';
import 'core/platform/device_integrations.dart';
import 'features/kitties/kitty_pages.dart';
import 'features/kitties/kitty_model.dart';
import 'features/kitties/kitty_repository.dart';
import 'features/dashboard/dashboard_page.dart';
import 'features/dashboard/dashboard_repository.dart';
import 'features/draws/auction_repository.dart';
import 'features/draws/auction_pages.dart';
import 'features/draws/draw_repository.dart';
import 'features/draws/draw_pages.dart';
import 'features/draws/payout_repository.dart';
import 'features/ledger/payment_pages.dart';
import 'features/ledger/payment_repository.dart';
import 'features/members/enrollment_repository.dart';
import 'features/members/member_pages.dart';
import 'features/members/member_repository.dart';
import 'features/security/settings_page.dart';
import 'features/security/app_lock_service.dart';

void main() {
  runApp(KittyManagerApp(database: AppDatabase()));
}

class KittyManagerApp extends StatelessWidget {
  const KittyManagerApp({this.database, super.key});

  final AppDatabase? database;

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF006B5F);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.light,
      surface: const Color(0xFFF7F9F8),
    );

    return MaterialApp(
      title: 'Kitty Manager',
      theme: ThemeData(
        colorScheme: colorScheme,
        scaffoldBackgroundColor: colorScheme.surface,
        appBarTheme: AppBarTheme(
          backgroundColor: colorScheme.surface,
          foregroundColor: colorScheme.onSurface,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: colorScheme.secondaryContainer,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            return TextStyle(
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
            );
          }),
        ),
        useMaterial3: true,
      ),
      home: KittyHomeShell(database: database),
    );
  }
}

class KittyHomeShell extends StatefulWidget {
  const KittyHomeShell({this.database, super.key});

  final AppDatabase? database;

  @override
  State<KittyHomeShell> createState() => _KittyHomeShellState();
}

class _KittyHomeShellState extends State<KittyHomeShell> {
  int _selectedIndex = 0;
  DueStatus? _ledgerInitialStatus;
  bool _locked = false;
  bool _lockChecked = false;
  final Map<int, Widget> _primaryPageCache = {};
  final Set<int> _visitedPrimaryPages = {0};

  @override
  void initState() {
    super.initState();
    _lockChecked = true;
    _checkLock();
  }

  Future<void> _checkLock() async {
    final lock = AppLockService(
      secretStore: DeviceSecretStore(),
      biometricGateway: LocalBiometricGateway(),
    );
    var enabled = false;
    try {
      enabled = await lock.isEnabled();
    } catch (_) {
      enabled = false;
    }
    if (!mounted) return;
    setState(() {
      _lockChecked = true;
      _locked = enabled;
    });
    if (enabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showUnlock(lock));
    }
  }

  Future<void> _showUnlock(AppLockService lock) async {
    final pinController = TextEditingController();
    final unlocked = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Unlock Kitty Manager'),
        content: TextField(
          controller: pinController,
          obscureText: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'PIN'),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final valid = await lock.verifyPin(pinController.text);
              if (context.mounted) Navigator.pop(context, valid);
            },
            child: const Text('Unlock'),
          ),
        ],
      ),
    );
    pinController.dispose();
    if (mounted) setState(() => _locked = unlocked != true);
  }

  static const _destinations = <NavigationDestination>[
    NavigationDestination(
      icon: Icon(Icons.space_dashboard_outlined),
      selectedIcon: Icon(Icons.space_dashboard),
      label: 'Dashboard',
    ),
    NavigationDestination(
      icon: Icon(Icons.groups_outlined),
      selectedIcon: Icon(Icons.groups),
      label: 'Kitties',
    ),
    NavigationDestination(
      icon: Icon(Icons.people_outline),
      selectedIcon: Icon(Icons.people),
      label: 'Members',
    ),
    NavigationDestination(
      icon: Icon(Icons.receipt_long_outlined),
      selectedIcon: Icon(Icons.receipt_long),
      label: 'Ledger',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    if (!_lockChecked) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_locked) {
      return const Scaffold(
        body: Center(child: Text('Kitty Manager is locked')),
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final appBar = AppBar(
          title: const Text(
            'Kitty Manager',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          actions: [
            IconButton(
              tooltip: 'App settings',
              onPressed: () {
                final database = widget.database;
                if (database == null) return;
                Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => SecuritySettingsPage(database: database),
                  ),
                );
              },
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        );
        void onDestinationSelected(int index) {
          _visitedPrimaryPages.add(index);
          if (index != 3) {
            _ledgerInitialStatus = null;
          }
          if (index == 3 && _ledgerInitialStatus == null) {
            _primaryPageCache.remove(3);
          }
          setState(() => _selectedIndex = index);
        }

        if (constraints.maxWidth >= 840) {
          return Scaffold(
            appBar: appBar,
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  labelType: NavigationRailLabelType.all,
                  onDestinationSelected: onDestinationSelected,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.space_dashboard_outlined),
                      selectedIcon: Icon(Icons.space_dashboard),
                      label: Text('Dashboard'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.groups_outlined),
                      selectedIcon: Icon(Icons.groups),
                      label: Text('Kitties'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.people_outline),
                      selectedIcon: Icon(Icons.people),
                      label: Text('Members'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.receipt_long_outlined),
                      selectedIcon: Icon(Icons.receipt_long),
                      label: Text('Ledger'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1100),
                      child: SafeArea(child: _primaryPagesView()),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          appBar: appBar,
          body: SafeArea(child: _primaryPagesView()),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            destinations: _destinations,
            onDestinationSelected: onDestinationSelected,
          ),
        );
      },
    );
  }

  Widget _primaryPagesView() {
    return IndexedStack(
      index: _selectedIndex,
      children: [
        for (var index = 0; index < _destinations.length; index++)
          _visitedPrimaryPages.contains(index)
              ? _primaryPageAt(index)
              : const SizedBox.shrink(),
      ],
    );
  }

  Widget _primaryPageAt(int index) {
    final cached = _primaryPageCache[index];
    if (cached != null) {
      return cached;
    }
    final database = widget.database;
    Widget page;
    if (index == 0) {
      if (database == null) {
        page = const DashboardPlaceholder();
      } else {
        page = DashboardPage(
          repository: DashboardRepository(database),
          onOpenKitties: () => setState(() {
            _visitedPrimaryPages.add(1);
            _selectedIndex = 1;
          }),
          onOpenMembers: () => setState(() {
            _visitedPrimaryPages.add(2);
            _selectedIndex = 2;
          }),
          onOpenLedger: () => setState(() {
            _visitedPrimaryPages.add(3);
            _ledgerInitialStatus = DueStatus.overdue;
            _primaryPageCache.remove(3);
            _selectedIndex = 3;
          }),
          onOpenDraw: (kittyId, cycleNumber) async {
            final kitty = await KittyRepository(database).findById(kittyId);
            if (!mounted || kitty == null) return;
            await Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (_) => kitty.mode == KittyMode.auction
                    ? AuctionCyclesPage(
                        kitty: kitty,
                        repository: AuctionRepository(database),
                        cycleNumber: cycleNumber,
                      )
                    : DrawCyclesPage(
                        kitty: kitty,
                        repository: DrawRepository(database),
                        cycleNumber: cycleNumber,
                      ),
              ),
            );
          },
        );
      }
    } else if (database == null) {
      page = EmptyFeaturePage(title: _destinations[index].label);
    } else {
      page = switch (index) {
        1 => KittyListPage(
          database: database,
          repository: KittyRepository(database),
          auctionRepository: AuctionRepository(database),
          drawRepository: DrawRepository(database),
          payoutRepository: PayoutRepository(database),
        ),
        2 => MemberListPage(
          repository: MemberRepository(database),
          contactGateway: DeviceContactGateway(),
          database: database,
        ),
        _ => LedgerPage(
          repository: PaymentRepository(database),
          kittyRepository: KittyRepository(database),
          enrollmentRepository: EnrollmentRepository(database),
          initialStatus: _ledgerInitialStatus,
        ),
      };
    }
    _primaryPageCache[index] = page;
    return page;
  }
}

class DashboardPlaceholder extends StatelessWidget {
  const DashboardPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(
          'Your kitty overview',
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w800, color: colors.onSurface),
        ),
        const SizedBox(height: 6),
        Text(
          'Your records stay on this device.',
          style: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 22),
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
                const Text(
                  '₹1,00,000',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  'Collected of ₹1,50,000 target',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                LinearProgressIndicator(
                  value: 2 / 3,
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
        const Row(
          children: [
            Expanded(
              child: _MetricCard(
                label: 'Active kitties',
                value: '0',
                icon: Icons.groups_outlined,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _MetricCard(
                label: 'Overdue dues',
                value: '0',
                icon: Icons.notifications_none,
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
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: colors.primary),
            const SizedBox(height: 12),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class EmptyFeaturePage extends StatelessWidget {
  const EmptyFeaturePage({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '$title workspace',
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}
