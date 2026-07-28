import 'package:cloud_firestore/cloud_firestore.dart';

class ShopModel {
  final String id;

  // Shop Information
  final String shopName;
  final String description;
  final String address;
  final String city;

  // Images
  final String logoUrl;
  final String bannerUrl;

  // Owner Information
  final String ownerName;
  final String ownerUid;
  final String email;
  final String phone;

  // Shop Details
  final double rating;
  final double deliveryFee;
  final double minimumOrder;
  final int estimatedDeliveryTime;

  // Statistics
  final int totalProducts;
  final int totalOrders;
  final int totalReviews;

  // Status
  final bool isActive;

  // Working Hours
  final String openingTime;
  final String closingTime;



  ShopModel({
    required this.id,
    required this.shopName,
    required this.description,
    required this.address,
    required this.city,
    required this.logoUrl,
    required this.bannerUrl,
    required this.ownerName,
    required this.ownerUid,
    required this.email,
    required this.phone,
    required this.rating,
    required this.deliveryFee,
    required this.minimumOrder,
    required this.estimatedDeliveryTime,
    required this.totalProducts,
    required this.totalOrders,
    required this.totalReviews,
    required this.isActive,
    required this.openingTime,
    required this.closingTime,

  });

  factory ShopModel.fromMap(Map<String, dynamic> map, String id) {
    return ShopModel(
      id: id,
      shopName: map['shopName'] ?? '',
      description: map['description'] ?? '',
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      logoUrl: map['logoUrl'] ?? '',
      bannerUrl: map['bannerUrl'] ?? '',
      ownerName: map['ownerName'] ?? '',
      ownerUid: map['ownerUid'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      deliveryFee: (map['deliveryFee'] ?? 0).toDouble(),
      minimumOrder: (map['minimumOrder'] ?? 0).toDouble(),
      estimatedDeliveryTime: map['estimatedDeliveryTime'] ?? 30,
      totalProducts: map['totalProducts'] ?? 0,
      totalOrders: map['totalOrders'] ?? 0,
      totalReviews: map['totalReviews'] ?? 0,
      isActive: map['isActive'] ?? true,
      openingTime: map['openingTime'] ?? '09:00 AM',
      closingTime: map['closingTime'] ?? '10:00 PM',

    );
  }

  Map<String, dynamic> toMap() {
    return {
      'shopName': shopName,
      'description': description,
      'address': address,
      'city': city,
      'logoUrl': logoUrl,
      'bannerUrl': bannerUrl,
      'ownerName': ownerName,
      'ownerUid': ownerUid,
      'email': email,
      'phone': phone,
      'rating': rating,
      'deliveryFee': deliveryFee,
      'minimumOrder': minimumOrder,
      'estimatedDeliveryTime': estimatedDeliveryTime,
      'totalProducts': totalProducts,
      'totalOrders': totalOrders,
      'totalReviews': totalReviews,
      'isActive': isActive,
      'openingTime': openingTime,
      'closingTime': closingTime,

    };
  }
}