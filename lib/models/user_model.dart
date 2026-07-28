import 'package:cloud_firestore/cloud_firestore.dart';

/// The four roles supported by Zen Mart Pro.
enum UserRole {
  superAdmin,
  vendor,
  customer,
  rider,
}

extension UserRoleX on UserRole {
  String get value {
    switch (this) {
      case UserRole.superAdmin:
        return 'super_admin';
      case UserRole.vendor:
        return 'vendor';
      case UserRole.customer:
        return 'customer';
      case UserRole.rider:
        return 'rider';
    }
  }

  static UserRole fromString(String value) {
    switch (value) {
      case 'super_admin':
        return UserRole.superAdmin;

      case 'vendor':
        return UserRole.vendor;

      case 'rider':
        return UserRole.rider;

      case 'customer':
      default:
        return UserRole.customer;
    }
  }

  String get displayName {
    switch (this) {
      case UserRole.superAdmin:
        return 'Super Admin';

      case UserRole.vendor:
        return 'Vendor';

      case UserRole.customer:
        return 'Customer';

      case UserRole.rider:
        return 'Rider';
    }
  }
}

class UserModel {
  final String uid;

  final String name;
  final String email;
  final String phone;

  final UserRole role;

  /// Only vendors have a shop.
  final String? shopId;

  final String? profileImageUrl;

  final bool phoneVerified;

  /// Admin can disable any account.
  final bool isActive;

  final Timestamp createdAt;

  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.shopId,
    this.profileImageUrl,
    this.phoneVerified = false,
    this.isActive = true,
    required this.createdAt,
  });

  factory UserModel.fromMap(
      Map<String, dynamic> map,
      String uid,
      ) {
    return UserModel(
      uid: uid,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      role: UserRoleX.fromString(
        map['role'] ?? 'customer',
      ),
      shopId: map['shopId'],
      profileImageUrl: map['profileImageUrl'],
      phoneVerified: map['phoneVerified'] ?? false,
      isActive: map['isActive'] ?? true,
      createdAt: map['createdAt'] ?? Timestamp.now(),
    );
  }

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    return UserModel.fromMap(
      doc.data() as Map<String, dynamic>,
      doc.id,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'role': role.value,
      'shopId': shopId,
      'profileImageUrl': profileImageUrl,
      'phoneVerified': phoneVerified,
      'isActive': isActive,
      'createdAt': createdAt,
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    UserRole? role,
    String? shopId,
    String? profileImageUrl,
    bool? phoneVerified,
    bool? isActive,
    Timestamp? createdAt,
  }) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      shopId: shopId ?? this.shopId,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      phoneVerified: phoneVerified ?? this.phoneVerified,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  bool get isAdmin => role == UserRole.superAdmin;

  bool get isVendor => role == UserRole.vendor;

  bool get isCustomer => role == UserRole.customer;

  bool get isRider => role == UserRole.rider;

  bool get hasShop =>
      shopId != null && shopId!.trim().isNotEmpty;
}