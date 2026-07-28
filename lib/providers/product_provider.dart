import 'dart:async';

import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();

  StreamSubscription<List<ProductModel>>? _subscription;

  List<ProductModel> _products = [];
  List<ProductModel> _filteredProducts = [];

  ProductModel? _selectedProduct;

  bool _isLoading = false;
  String? _error;

  String _searchQuery = '';
  String _selectedCategory = '';

  //======================
  // Getters
  //======================

  List<ProductModel> get products {
    if (_searchQuery.isEmpty && _selectedCategory.isEmpty) {
      return _products;
    }
    return _filteredProducts;
  }

  ProductModel? get selectedProduct => _selectedProduct;

  bool get isLoading => _isLoading;

  String? get error => _error;

  bool get hasProducts => products.isNotEmpty;

  int get totalProducts => _products.length;

  //======================
  // Private Helpers
  //======================

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _error = message;
    notifyListeners();
  }

  void _applyFilters() {
    Iterable<ProductModel> list = _products;

    if (_selectedCategory.isNotEmpty) {
      list = list.where(
            (p) => p.categoryId == _selectedCategory,
      );
    }

    if (_searchQuery.isNotEmpty) {
      final keyword = _searchQuery.toLowerCase();

      list = list.where(
            (p) =>
        p.name.toLowerCase().contains(keyword) ||
            p.sku.toLowerCase().contains(keyword),
      );
    }

    _filteredProducts = list.toList();

    notifyListeners();
  }

  //======================
  // Load Products
  //======================

  Future<void> loadProducts(String shopId) async {
    _setLoading(true);

    await _subscription?.cancel();

    _subscription = _productService
        .getShopProducts(shopId)
        .listen(
          (data) {
        _products = data;
        _applyFilters();
        _setLoading(false);
      },
      onError: (e) {
        _setError(e.toString());
        _setLoading(false);
      },
    );
  }

  Future<void> refresh(String shopId) async {
    await loadProducts(shopId);
  }

  //======================
  // CRUD
  //======================

  Future<bool> addProduct(ProductModel product) async {
    try {
      _setLoading(true);

      final exists = await _productService.productNameExists(
        product.shopId,
        product.name,
      );

      if (exists) {
        _setError("Product already exists.");
        _setLoading(false);
        return false;
      }

      await _productService.addProduct(product);

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateProduct(ProductModel product) async {
    try {
      _setLoading(true);

      final exists = await _productService.productNameExists(
        product.shopId,
        product.name,
        excludeId: product.id,
      );

      if (exists) {
        _setError("Product already exists.");
        _setLoading(false);
        return false;
      }

      await _productService.updateProduct(product);

      _selectedProduct = product;

      _setLoading(false);

      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> deleteProduct(
      String productId,
      String shopId,
      ) async {
    try {
      _setLoading(true);

      await _productService.deleteProduct(
        productId,
        shopId,
      );

      if (_selectedProduct?.id == productId) {
        _selectedProduct = null;
      }

      _setLoading(false);

      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  //======================
  // Inventory
  //======================

  Future<void> toggleAvailability(
      String productId,
      bool value,
      ) async {
    try {
      await _productService.toggleAvailability(
        productId,
        value,
      );
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> updateStock(
      String productId,
      int stock,
      ) async {
    try {
      await _productService.updateStock(
        productId,
        stock,
      );
    } catch (e) {
      _setError(e.toString());
    }
  }

  //======================
  // Search
  //======================

  void searchProducts(String query) {
    _searchQuery = query.trim();

    _applyFilters();
  }

  void filterByCategory(String categoryId) {
    _selectedCategory = categoryId;

    _applyFilters();
  }

  void clearFilters() {
    _selectedCategory = '';
    _searchQuery = '';

    _filteredProducts.clear();

    notifyListeners();
  }

  //======================
  // Selection
  //======================

  void selectProduct(ProductModel product) {
    _selectedProduct = product;
    notifyListeners();
  }

  void clearSelection() {
    _selectedProduct = null;
    notifyListeners();
  }

  //======================
  // Utilities
  //======================

  Future<void> reloadCurrentShop(String shopId) async {
    await loadProducts(shopId);
  }

  ProductModel? findById(String id) {
    try {
      return _products.firstWhere(
            (e) => e.id == id,
      );
    } catch (_) {
      return null;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  //======================
  // Dispose
  //======================

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}