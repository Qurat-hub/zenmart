import 'package:cloud_firestore/cloud_firestore.dart';

/// A product category that belongs to a single vendor's shop.
/// Vendors manage their own categories and assign products to them.
class CategoryModel {
  final String id;
  final String shopId;
  final String name;
  final String imageUrl;
  final int sortOrder;
  final bool isActive;
  final Timestamp createdAt;

  CategoryModel({
    required this.id,
    required this.shopId,
    required this.name,
    this.imageUrl = '',
    this.sortOrder = 0,
    this.isActive = true,
    required this.createdAt,
  });

  factory CategoryModel.fromMap(Map<String, dynamic> map, String id) {
    return CategoryModel(
      id: id,
      shopId: map['shopId'] ?? '',
      name: map['name'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      sortOrder: map['sortOrder'] ?? 0,
      isActive: map['isActive'] ?? true,
      createdAt: map['createdAt'] ?? Timestamp.now(),
    );
  }

  factory CategoryModel.fromFirestore(DocumentSnapshot doc) {
    return CategoryModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
  }

  Map<String, dynamic> toMap() {
    return {
      'shopId': shopId,
      'name': name,
      'imageUrl': imageUrl,
      'sortOrder': sortOrder,
      'isActive': isActive,
      'createdAt': createdAt,
    };
  }

  CategoryModel copyWith({
    String? name,
    String? imageUrl,
    int? sortOrder,
    bool? isActive,
  }) {
    return CategoryModel(
      id: id,
      shopId: shopId,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      sortOrder: sortOrder ?? this.sortOrder,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt,
    );
  }
}
