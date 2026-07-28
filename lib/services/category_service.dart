import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category_model.dart';

/// Handles Firestore reads/writes for the `categories` collection.
/// Every category belongs to exactly one shop (vendor-scoped).
class CategoryService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _categories => _firestore.collection('categories');

  /// Live list of categories for a shop, ordered for display.
  Stream<List<CategoryModel>> getShopCategories(String shopId) {
    return _categories
        .where('shopId', isEqualTo: shopId)
        .orderBy('sortOrder')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CategoryModel.fromMap(
                doc.data() as Map<String, dynamic>, doc.id))
            .toList());
  }

  Future<CategoryModel?> getCategoryById(String categoryId) async {
    final doc = await _categories.doc(categoryId).get();
    if (!doc.exists) return null;
    return CategoryModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
  }

  /// Prevents adding a duplicate category name within the same shop.
  Future<bool> categoryNameExists(String shopId, String name,
      {String? excludeId}) async {
    final snapshot = await _categories
        .where('shopId', isEqualTo: shopId)
        .where('name', isEqualTo: name.trim())
        .get();
    return snapshot.docs.any((doc) => doc.id != excludeId);
  }

  Future<void> addCategory(CategoryModel category) async {
    await _categories.add(category.toMap());
  }

  Future<void> updateCategory(CategoryModel category) async {
    await _categories.doc(category.id).update(category.toMap());
  }

  Future<void> deleteCategory(String categoryId) async {
    await _categories.doc(categoryId).delete();
  }

  Future<void> toggleActive(String categoryId, bool isActive) async {
    await _categories.doc(categoryId).update({'isActive': isActive});
  }
}
