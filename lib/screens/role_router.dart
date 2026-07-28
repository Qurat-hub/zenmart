import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user_model.dart';
import '../providers/auth_provider.dart';
import '../providers/wishlist_provider.dart';

import 'auth/login_screen.dart';
import 'customer/customer_dashboard.dart';
import 'rider/rider_dashboard.dart';
import 'super_admin/super_admin_dashboard.dart';
import 'vendor/vendor_dashboard.dart';

class RoleRouter extends StatefulWidget {
  const RoleRouter({super.key});

  @override
  State<RoleRouter> createState() => _RoleRouterState();
}

class _RoleRouterState extends State<RoleRouter> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final auth = context.read<AuthProvider>();

    context.read<WishlistProvider>().bindUser(
      auth.role == UserRole.customer
          ? auth.currentUser?.uid
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (auth.status == AuthStatus.unknown) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (auth.status == AuthStatus.unauthenticated ||
        auth.currentUser == null) {
      return const LoginScreen();
    }

    final user = auth.currentUser!;

    if (!user.isActive) {
      return const Scaffold(
        body: Center(
          child: Text(
            "This account has been disabled.",
          ),
        ),
      );
    }

    switch (user.role) {
      case UserRole.superAdmin:
        return const SuperAdminDashboard();

      case UserRole.vendor:
        if (!user.hasShop) {
          return Scaffold(
            appBar: AppBar(
              title: const Text("Vendor"),
            ),
            body: const Center(
              child: Text(
                "No shop has been assigned to your account.\n\nPlease contact the Super Admin.",
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        return VendorDashboard(
          shopId: user.shopId!,
        );

      case UserRole.customer:
        return const CustomerDashboard();

      case UserRole.rider:
        return const RiderDashboard();
    }
  }
}