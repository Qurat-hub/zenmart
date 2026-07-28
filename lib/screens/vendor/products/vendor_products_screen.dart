import 'package:flutter/material.dart';
import '../../../models/category_model.dart';
import '../../../models/product_model.dart';
import '../../../services/category_service.dart';
import '../../../services/image_upload_service.dart';
import '../../../services/product_service.dart';
import '../../../widgets/category_chip.dart';
import '../../../widgets/common/empty_state.dart';
import '../../../widgets/common/error_state.dart';
import '../../../widgets/common/shimmer_loading.dart';
import '../../../widgets/confirm_dialog.dart';
import '../../../widgets/product_card.dart';
import '../categories/manage_categories_screen.dart';
import 'add_edit_product_screen.dart';

/// The vendor's product catalog: search, filter by category, and manage
/// every product belonging to their shop.
class VendorProductsScreen extends StatefulWidget {
  final String shopId;

  const VendorProductsScreen({super.key, required this.shopId});

  @override
  State<VendorProductsScreen> createState() => _VendorProductsScreenState();
}

class _VendorProductsScreenState extends State<VendorProductsScreen> {
  final ProductService _productService = ProductService();
  final CategoryService _categoryService = CategoryService();
  final ImageUploadService _imageService = ImageUploadService.instance;

  String _searchQuery = '';
  String? _selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Products'),
        actions: [
          IconButton(
            tooltip: 'Manage Categories',
            icon: const Icon(Icons.category_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ManageCategoriesScreen(shopId: widget.shopId),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => AddEditProductScreen(shopId: widget.shopId),
          ),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search your products',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) =>
                  setState(() => _searchQuery = value.trim().toLowerCase()),
            ),
          ),
          _buildCategoryFilterRow(),
          const SizedBox(height: 4),
          Expanded(child: _buildProductList()),
        ],
      ),
    );
  }

  Widget _buildCategoryFilterRow() {
    return StreamBuilder<List<CategoryModel>>(
      stream: _categoryService.getShopCategories(widget.shopId),
      builder: (context, snapshot) {
        final categories = snapshot.data ?? [];
        if (categories.isEmpty) return const SizedBox.shrink();

        return SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              CategoryChip(
                label: 'All',
                selected: _selectedCategoryId == null,
                onTap: () => setState(() => _selectedCategoryId = null),
              ),
              ...categories.map(
                (category) => CategoryChip(
                  label: category.name,
                  selected: _selectedCategoryId == category.id,
                  onTap: () => setState(() {
                    _selectedCategoryId =
                        _selectedCategoryId == category.id ? null : category.id;
                  }),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProductList() {
    return StreamBuilder<List<ProductModel>>(
      stream: _productService.getShopProducts(widget.shopId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const ShimmerListLoading(itemCount: 6);
        }

        if (snapshot.hasError) {
          return ErrorState(
            message: snapshot.error.toString(),
            onRetry: () => setState(() {}),
          );
        }

        var products = snapshot.data ?? [];

        if (_selectedCategoryId != null) {
          products =
              products.where((p) => p.categoryId == _selectedCategoryId).toList();
        }

        if (_searchQuery.isNotEmpty) {
          products = products
              .where((p) => p.name.toLowerCase().contains(_searchQuery))
              .toList();
        }

        if (products.isEmpty) {
          return EmptyState(
            icon: Icons.inventory_2_outlined,
            title: snapshot.data == null || snapshot.data!.isEmpty
                ? 'No products yet'
                : 'No matching products',
            subtitle: snapshot.data == null || snapshot.data!.isEmpty
                ? 'Add your first product to start selling.'
                : 'Try a different search or filter.',
            actionLabel:
                snapshot.data == null || snapshot.data!.isEmpty ? 'Add Product' : null,
            onAction: snapshot.data == null || snapshot.data!.isEmpty
                ? () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            AddEditProductScreen(shopId: widget.shopId),
                      ),
                    )
                : null,
          );
        }

        return RefreshIndicator(
          onRefresh: () async => setState(() {}),
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductListTile(
                product: product,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => AddEditProductScreen(
                      shopId: widget.shopId,
                      product: product,
                    ),
                  ),
                ),
                onEdit: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => AddEditProductScreen(
                      shopId: widget.shopId,
                      product: product,
                    ),
                  ),
                ),
                onAvailabilityChanged: (value) =>
                    _productService.toggleAvailability(product.id, value),
                onDelete: () => _deleteProduct(product),
              );
            },
          ),
        );
      },
    );
  }

  Future<void> _deleteProduct(ProductModel product) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Delete product?',
      message: '"${product.name}" will be permanently removed from your shop.',
    );
    if (!confirmed) return;

    try {
      await _productService.deleteProduct(product.id, widget.shopId);
      if (product.imageUrl.isNotEmpty) {
        // Best-effort cleanup; do not block the UI on storage deletion.
        _imageService.deleteImage(product.imageUrl);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Product deleted')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete: $e')),
        );
      }
    }
  }
}
