import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class ProductService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference get _products => _db.collection("products");
  CollectionReference get _shops => _db.collection("shops");

  // ---------------------------------------------------------------------
  // Create
  // ---------------------------------------------------------------------

  /// Adds a product and keeps the parent shop's `totalProducts` counter
  /// in sync via a batched write.
  Future<void> addProduct(ProductModel product) async {
    final batch = _db.batch();
    final productRef = _products.doc();

    batch.set(productRef, product.toMap());
    batch.update(_shops.doc(product.shopId), {
      'totalProducts': FieldValue.increment(1),
    });

    await batch.commit();
  }

  // ---------------------------------------------------------------------
  // Read
  // ---------------------------------------------------------------------

  /// Live stream of every product belonging to a shop (vendor's own list).
  Stream<List<ProductModel>> getShopProducts(String shopId) {
    return _products
        .where("shopId", isEqualTo: shopId)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(
                doc.data() as Map<String, dynamic>, doc.id))
            .toList());
  }

  /// Live stream of only the available products for a shop (customer view).
  Stream<List<ProductModel>> getAvailableShopProducts(String shopId) {
    return _products
        .where("shopId", isEqualTo: shopId)
        .where("isAvailable", isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(
                doc.data() as Map<String, dynamic>, doc.id))
            .toList());
  }

  Stream<ProductModel> getProduct(String productId) {
    return _products.doc(productId).snapshots().map(
        (doc) => ProductModel.fromMap(doc.data() as Map<String, dynamic>, doc.id));
  }

  Future<ProductModel?> getProductOnce(String productId) async {
    final doc = await _products.doc(productId).get();
    if (!doc.exists) return null;
    return ProductModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
  }

  /// Prevents a vendor from creating two products with the same name
  /// within their own shop.
  Future<bool> productNameExists(String shopId, String name,
      {String? excludeId}) async {
    final snapshot = await _products
        .where('shopId', isEqualTo: shopId)
        .where('productName', isEqualTo: name.trim())
        .get();
    return snapshot.docs.any((doc) => doc.id != excludeId);
  }

  // ---------------------------------------------------------------------
  // Update
  // ---------------------------------------------------------------------

  Future<void> updateProduct(ProductModel product) async {
    await _products.doc(product.id).update(product.toMap());
  }

  Future<void> toggleAvailability(String productId, bool isAvailable) async {
    await _products.doc(productId).update({
      'isAvailable': isAvailable,
      'updatedAt': Timestamp.now(),
    });
  }

  Future<void> updateStock(String productId, int newStock) async {
    if (newStock < 0) {
      throw ArgumentError('Stock cannot be negative.');
    }
    await _products.doc(productId).update({
      'stock': newStock,
      'updatedAt': Timestamp.now(),
    });
  }

  // ---------------------------------------------------------------------
  // Delete
  // ---------------------------------------------------------------------

  /// Deletes a product and decrements the parent shop's product counter.
  Future<void> deleteProduct(String productId, String shopId) async {
    final batch = _db.batch();
    batch.delete(_products.doc(productId));
    batch.update(_shops.doc(shopId), {
      'totalProducts': FieldValue.increment(-1),
    });
    await batch.commit();
  }
}
