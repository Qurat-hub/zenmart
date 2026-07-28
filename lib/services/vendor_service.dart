import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VendorService {

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  Future<void> createVendor({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {


    // Create Firebase Auth account
    UserCredential credential =
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );


    final uid = credential.user!.uid;


    // Create Firestore profile
    await _firestore
        .collection("users")
        .doc(uid)
        .set({

      "uid": uid,
      "name": name,
      "email": email,
      "phone": phone,
      "role": "vendor",
      "shopId": null,
      "isActive": true,
      "phoneVerified": false,
      "profileImageUrl": null,
      "createdAt": Timestamp.now(),

    });


  }
}