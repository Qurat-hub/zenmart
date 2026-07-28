import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/common/stat_card.dart';
import '../shared/settings_screen.dart';
import 'vendor_management_screen.dart';
import 'order_management_screen.dart';

class SuperAdminDashboard extends StatefulWidget {
  const SuperAdminDashboard({super.key});

  @override
  State<SuperAdminDashboard> createState() => _SuperAdminDashboardState();
}

class _SuperAdminDashboardState extends State<SuperAdminDashboard> {
  int _selectedIndex = 0;

  late final List<Widget> _screens = [
    const _SuperAdminHome(),
    const VendorManagementScreen(),
    const OrderManagementScreen(),
    const SettingsScreen(roleLabel: 'Super Admin'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,

        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },

        destinations: const [

          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),

          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Vendors',
          ),

          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),

          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}


// ================= HOME DASHBOARD =================

class _SuperAdminHome extends StatelessWidget {
  const _SuperAdminHome();

  @override
  Widget build(BuildContext context) {

    final stats = [

      (
      'Total Vendors',
      '0',
      Icons.storefront_rounded,
      AppColors.primary,
      ),

      (
      'Total Riders',
      '0',
      Icons.two_wheeler_rounded,
      AppColors.secondary,
      ),

      (
      'Total Customers',
      '0',
      Icons.people_rounded,
      AppColors.accent,
      ),

      (
      'Open Complaints',
      '0',
      Icons.report_problem_rounded,
      AppColors.warning,
      ),

    ];


    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Super Admin',
        ),
      ),


      body: GridView.builder(

        padding: const EdgeInsets.all(16),

        itemCount: stats.length,


        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(

          crossAxisCount: 2,

          crossAxisSpacing: 14,

          mainAxisSpacing: 14,

          childAspectRatio: 1.25,

        ),


        itemBuilder: (context, index) {

          final item = stats[index];


          return StatCard(

            label: item.$1,

            value: item.$2,

            icon: item.$3,

            accentColor: item.$4,

          );

        },

      ),

    );
  }
}