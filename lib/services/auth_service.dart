import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  //=====================================================
  // Login
  //=====================================================

  Future<UserModel?> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final uid = credential.user!.uid;

    final profile = await fetchUserProfile(uid);

    if (profile == null) {
      await signOut();
      throw Exception("User profile not found.");
    }

    if (!profile.isActive) {
      await signOut();
      throw Exception("This account has been disabled.");
    }

    return profile;
  }

  //=====================================================
  // Customer Registration
  //=====================================================

  Future<UserModel> signUpCustomer({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final credential =
    await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final uid = credential.user!.uid;

    final user = UserModel(
      uid: uid,
      name: name,
      email: email.trim(),
      phone: phone,
      role: UserRole.customer,
      shopId: null,
      profileImageUrl: null,
      phoneVerified: false,
      isActive: true,
      createdAt: Timestamp.now(),
    );

    await _firestore
        .collection("users")
        .doc(uid)
        .set(user.toMap());

    return user;
  }

  //=====================================================
  // Fetch User Profile
  //=====================================================

  Future<UserModel?> fetchUserProfile(String uid) async {
    final doc =
    await _firestore.collection("users").doc(uid).get();

    if (!doc.exists) return null;

    return UserModel.fromFirestore(doc);
  }

  //=====================================================
  // Password Reset
  //=====================================================

  Future<void> sendPasswordResetEmail(String email) {
    return _auth.sendPasswordResetEmail(
      email: email.trim(),
    );
  }

  //=====================================================
  // Phone Verification
  //=====================================================

  Future<void> sendOtp({
    required String phoneNumber,
    required Function(String verificationId) onCodeSent,
    required Function(FirebaseAuthException e) onError,
  }) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (_) {},
      verificationFailed: onError,
      codeSent: (verificationId, _) {
        onCodeSent(verificationId);
      },
      codeAutoRetrievalTimeout: (_) {},
    );
  }

  Future<void> linkPhoneOtp({
    required String verificationId,
    required String smsCode,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw FirebaseAuthException(
        code: "no-user",
        message: "No signed in user.",
      );
    }

    final credential =
    PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );

    await user.linkWithCredential(credential);

    await _firestore
        .collection("users")
        .doc(user.uid)
        .update({
      "phoneVerified": true,
    });
  }

  //=====================================================
  // Logout
  //=====================================================

  Future<void> signOut() async {
    await _auth.signOut();
  }
}