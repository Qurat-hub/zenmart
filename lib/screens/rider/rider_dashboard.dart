import 'package:flutter/material.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/stat_card.dart';
import '../shared/settings_screen.dart';

class RiderDashboard extends StatefulWidget {
  const RiderDashboard({super.key});

  @override
  State<RiderDashboard> createState() => _RiderDashboardState();
}

class _RiderDashboardState extends State<RiderDashboard> {
  int _index = 0;

  final _screens = const [
    _RiderHome(),
    _RiderPlaceholder(title: 'Active Delivery', icon: Icons.local_shipping_rounded),
    _RiderPlaceholder(title: 'Earnings', icon: Icons.payments_rounded),
    SettingsScreen(roleLabel: 'Rider'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Dashboard'),
          NavigationDestination(
              icon: Icon(Icons.local_shipping_outlined),
              selectedIcon: Icon(Icons.local_shipping),
              label: 'Delivery'),
          NavigationDestination(
              icon: Icon(Icons.payments_outlined),
              selectedIcon: Icon(Icons.payments),
              label: 'Earnings'),
          NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: 'Settings'),
        ],
      ),
    );
  }
}

class _RiderHome extends StatelessWidget {
  const _RiderHome();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rider Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GradientHeroBanner(
              message:
                  'You\'re online. New delivery requests\nwill appear here.',
            ),
            const SizedBox(height: 20),
            Text('Available Orders',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Expanded(
              child: EmptyState(
                icon: Icons.two_wheeler_rounded,
                title: 'No delivery requests',
                subtitle: 'Stay online — new orders will show up here.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RiderPlaceholder extends StatelessWidget {
  final String title;
  final IconData icon;
  const _RiderPlaceholder({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text('$title module coming soon'),
          ],
        ),
      ),
    );
  }
}
