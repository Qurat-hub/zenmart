import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/shop_model.dart';

class ShopService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _shops => _firestore.collection('shops');

  // Get all active shops
  Stream<List<ShopModel>> getShops() {
    return _shops.snapshots().map((snapshot) {
      print("Documents found: ${snapshot.docs.length}");

      return snapshot.docs
          .map((doc) => ShopModel.fromMap(
        doc.data() as Map<String, dynamic>,
        doc.id,
      ))
          .toList();
    });
  }

  // Get one shop
  Stream<ShopModel> getShop(String shopId) {
    return _shops.doc(shopId).snapshots().map((doc) {
      return ShopModel.fromMap(
          doc.data() as Map<String, dynamic>, doc.id);
    });
  }

  // Create shop
  Future<void> addShop(ShopModel shop) async {
    await _shops.doc(shop.id).set(shop.toMap());
  }

  // Update shop
  Future<void> updateShop(ShopModel shop) async {
    await _shops.doc(shop.id).update(shop.toMap());
  }

  // Delete shop
  Future<void> deleteShop(String shopId) async {
    await _shops.doc(shopId).delete();
  }

  // Assign vendor
  Future<void> assignVendor(
      String shopId,
      String vendorId,
      ) async {
    await _shops.doc(shopId).update({
      'vendorId': vendorId,
    });
  }
}