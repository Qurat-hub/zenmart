import 'package:flutter/material.dart';
import 'package:zenmart_pro/theme/app_colors.dart';
import 'package:zenmart_pro/widgets/theme_toggle_widget.dart';

import '../../services/shop_service.dart';
import '../../models/shop_model.dart';
import '../../widgets/shop_card.dart';

class CustomerHomeScreen extends StatelessWidget {
   const CustomerHomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final ShopService shopService = ShopService();


    final isDark = Theme.of(context).brightness == Brightness.dark;


    return Scaffold(
      appBar: AppBar(
        title: const Text('Zen Mart Pro'),
        actions: const [ThemeToggleIconButton(), SizedBox(width: 8)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.brandGradient,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Text(
                'Discover shops near you and get\nfresh orders delivered fast.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Nearby Shops',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: StreamBuilder<List<ShopModel>>(
                stream: shopService.getShops(),
                builder: (context, snapshot) {

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (snapshot.hasError) {
                    return const Center(
                      child: Text("Something went wrong"),
                    );
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Text("No shops available"),
                    );
                  }

                  final shops = snapshot.data!;

                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: shops.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      return ShopCard(
                        shop: shops[index],
                        onTap: () {
                          // Next step:
                          // Open Shop Details Screen
                        },
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            const ThemeToggleWidget(),
          ],
        ),
      ),
    );
  }
}
