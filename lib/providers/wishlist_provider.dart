import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/product_model.dart';

/// Manages the signed-in customer's wishlist, backed by Firestore at
/// `users/{uid}/wishlist/{productId}` and kept in sync in real time via a
/// snapshot listener — so adds/removes reflect instantly across devices.
class WishlistProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String? _uid;
  StreamSubscription? _subscription;

  final List<ProductModel> _items = [];
  List<ProductModel> get items => List.unmodifiable(_items);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool isInWishlist(String productId) =>
      _items.any((p) => p.id == productId);

  /// Call once after login (and on logout with null) to bind/unbind the
  /// real-time listener to the correct user.
  void bindUser(String? uid) {
    if (_uid == uid) return;
    _uid = uid;
    _subscription?.cancel();
    _items.clear();

    if (uid == null) {
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    _subscription = _firestore
        .collection('users')
        .doc(uid)
        .collection('wishlist')
        .snapshots()
        .listen((snapshot) {
      _items
        ..clear()
        ..addAll(snapshot.docs
            .map((d) => ProductModel.fromMap(d.data(), d.id)));
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> addToWishlist(ProductModel product) async {
    if (_uid == null) return;
    // Optimistic update for instant UI feedback; snapshot listener reconciles.
    if (!isInWishlist(product.id)) {
      _items.add(product);
      notifyListeners();
    }
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('wishlist')
        .doc(product.id)
        .set(product.toMap());
  }

  Future<void> removeFromWishlist(String productId) async {
    if (_uid == null) return;
    _items.removeWhere((p) => p.id == productId);
    notifyListeners();
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('wishlist')
        .doc(productId)
        .delete();
  }

  Future<void> toggleWishlist(ProductModel product) async {
    if (isInWishlist(product.id)) {
      await removeFromWishlist(product.id);
    } else {
      await addToWishlist(product);
    }
  }

  /// Moves an item from the wishlist into the cart collection, then removes
  /// it from the wishlist. Cart writes go through the same `users/{uid}/cart`
  /// pattern so CartProvider (existing app logic) picks it up unchanged.
  Future<void> moveToCart(ProductModel product, {int quantity = 1}) async {
    if (_uid == null) return;
    final cartRef = _firestore
        .collection('users')
        .doc(_uid)
        .collection('cart')
        .doc(product.id);

    await cartRef.set({
      ...product.toMap(),
      'quantity': quantity,
    }, SetOptions(merge: true));

    await removeFromWishlist(product.id);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
