import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/wishlist_provider.dart';
import '../theme/app_colors.dart';

/// Drop this on any product card/tile to let a customer add or remove a
/// product from their wishlist. Reads/writes through [WishlistProvider],
/// which keeps Firestore and the UI in sync in real time.
class WishlistButton extends StatelessWidget {
  final ProductModel product;
  final double size;

  const WishlistButton({super.key, required this.product, this.size = 22});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final active = wishlist.isInWishlist(product.id);

    return GestureDetector(
      onTap: () => wishlist.toggleWishlist(product),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 6,
            ),
          ],
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (child, anim) =>
              ScaleTransition(scale: anim, child: child),
          child: Icon(
            active ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            key: ValueKey(active),
            color: active ? AppColors.error : AppColors.textSecondaryLight,
            size: size,
          ),
        ),
      ),
    );
  }
}
