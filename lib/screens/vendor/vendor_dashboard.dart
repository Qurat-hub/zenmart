import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product_model.dart';
import '../../providers/auth_provider.dart';
import '../../services/product_service.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/stat_card.dart';
import '../shared/settings_screen.dart';
import 'products/vendor_products_screen.dart';

class VendorDashboard extends StatefulWidget {
  const VendorDashboard({super.key, required String shopId});

  @override
  State<VendorDashboard> createState() => _VendorDashboardState();
}

class _VendorDashboardState extends State<VendorDashboard> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final shopId = context.watch<AuthProvider>().currentUser?.shopId;
    
    
    if (shopId == null || shopId.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'No shop is assigned to your account yet.\n'
              'Please contact the Super Admin.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final screens = [
      _VendorHome(shopId: shopId),
      VendorProductsScreen(shopId: shopId),
      const _VendorPlaceholder(title: 'Orders', icon: Icons.receipt_long_rounded),
      const SettingsScreen(roleLabel: 'Vendor'),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Dashboard'),
          NavigationDestination(
              icon: Icon(Icons.inventory_2_outlined),
              selectedIcon: Icon(Icons.inventory_2),
              label: 'Products'),
          NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long),
              label: 'Orders'),
          NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: 'Settings'),
        ],
      ),
    );
  }
}

class _VendorHome extends StatelessWidget {
  final String shopId;
  const _VendorHome({required this.shopId});

  @override
  Widget build(BuildContext context) {
    final productService = ProductService();

    return Scaffold(
      appBar: AppBar(title: const Text('My Shop')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GradientHeroBanner(
              message:
                  'Manage your assigned shop, add products,\nand track incoming orders.',
            ),
            const SizedBox(height: 20),
            Text('Today\'s Overview',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            StreamBuilder<List<ProductModel>>(
              stream: productService.getShopProducts(shopId),
              builder: (context, snapshot) {
                final products = snapshot.data ?? [];
                final outOfStock = products.where((p) => p.stock <= 0).length;

                return StatCardRow(
                  stats: [
                    StatCardData(
                      label: 'Total Products',
                      value: '${products.length}',
                      icon: Icons.inventory_2_rounded,
                      accentColor: AppColors.secondary,
                    ),
                    StatCardData(
                      label: 'Out of Stock',
                      value: '$outOfStock',
                      icon: Icons.warning_amber_rounded,
                      accentColor: AppColors.warning,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _VendorPlaceholder extends StatelessWidget {
  final String title;
  final IconData icon;
  const _VendorPlaceholder({required this.title, required this.icon});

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
