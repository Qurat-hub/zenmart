import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;

  final String shopId;
  final String categoryId;

  final String name;
  final String description;

  final double price;
  final double discountPrice;

  final int stock;
  final String sku;

  final String imageUrl;
  final List<String> galleryImages;

  final bool isAvailable;

  final Timestamp createdAt;
  final Timestamp updatedAt;

  ProductModel({
    required this.id,
    required this.shopId,
    required this.categoryId,
    required this.name,
    required this.description,
    required this.price,
    required this.discountPrice,
    required this.stock,
    this.sku = '',
    required this.imageUrl,
    this.galleryImages = const [],
    required this.isAvailable,
    required this.createdAt,
    required this.updatedAt,
  });

  /// True when a valid discount is set below the base price.
  bool get hasDiscount => discountPrice > 0 && discountPrice < price;

  /// The price a customer actually pays.
  double get effectivePrice => hasDiscount ? discountPrice : price;

  factory ProductModel.fromMap(
    Map<String, dynamic> data,
    String id,
  ) {
    return ProductModel(
      id: id,
      shopId: data['shopId'] ?? '',
      categoryId: data['categoryId'] ?? '',
      name: data['productName'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      discountPrice: (data['discountPrice'] ?? 0).toDouble(),
      stock: data['stock'] ?? 0,
      sku: data['sku'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      galleryImages: List<String>.from(data['galleryImages'] ?? const []),
      isAvailable: data['isAvailable'] ?? true,
      createdAt: data['createdAt'] ?? Timestamp.now(),
      updatedAt: data['updatedAt'] ?? data['createdAt'] ?? Timestamp.now(),
    );
  }

  factory ProductModel.fromFirestore(DocumentSnapshot doc) {
    return ProductModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
  }

  Map<String, dynamic> toMap() {
    return {
      "shopId": shopId,
      "categoryId": categoryId,
      "productName": name,
      "description": description,
      "price": price,
      "discountPrice": discountPrice,
      "stock": stock,
      "sku": sku,
      "imageUrl": imageUrl,
      "galleryImages": galleryImages,
      "isAvailable": isAvailable,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
    };
  }

  ProductModel copyWith({
    String? categoryId,
    String? name,
    String? description,
    double? price,
    double? discountPrice,
    int? stock,
    String? sku,
    String? imageUrl,
    List<String>? galleryImages,
    bool? isAvailable,
  }) {
    return ProductModel(
      id: id,
      shopId: shopId,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      discountPrice: discountPrice ?? this.discountPrice,
      stock: stock ?? this.stock,
      sku: sku ?? this.sku,
      imageUrl: imageUrl ?? this.imageUrl,
      galleryImages: galleryImages ?? this.galleryImages,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt,
      updatedAt: Timestamp.now(),
    );
  }
}
