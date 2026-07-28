import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';

enum AuthStatus {
  unknown,
  authenticated,
  unauthenticated,
}


class AuthProvider extends ChangeNotifier {

  final AuthService _authService = AuthService();


  AuthStatus _status = AuthStatus.unknown;

  UserModel? _currentUser;

  String? _errorMessage;

  bool _isLoading = false;



  AuthProvider() {

    _authService.authStateChanges.listen(_onAuthChanged);

  }



  AuthStatus get status => _status;

  UserModel? get currentUser => _currentUser;

  String? get errorMessage => _errorMessage;

  bool get isLoading => _isLoading;

  UserRole? get role => _currentUser?.role;



  // Firebase session listener

  Future<void> _onAuthChanged(user) async {


    if (user == null) {

      _currentUser = null;

      _status = AuthStatus.unauthenticated;


    } else {


      final profile =
      await _authService.fetchUserProfile(user.uid);



      if (profile != null) {

        _currentUser = profile;

        _status = AuthStatus.authenticated;


      } else {

        _currentUser = null;

        _status = AuthStatus.unauthenticated;

      }

    }


    notifyListeners();

  }




  // LOGIN

  Future<bool> login(String email, String password) async {
    _setLoading(true);

    try {
      final user = await _authService.signIn(
        email: email,
        password: password,
      );


      if (user == null) {
        throw Exception("User profile not found.");
      }


      _currentUser = user;

      _status = AuthStatus.authenticated;

      _errorMessage = null;


      return true;


    } catch (e) {

      _errorMessage = _friendlyError(e);

      return false;


    } finally {

      _setLoading(false);

    }
  }



  // CUSTOMER SIGNUP

  Future<bool> signUpCustomer({
    required String name,
    required String email,
    required String phone,
    required String password,

  }) async {


    _setLoading(true);



    try {


      final user =
      await _authService.signUpCustomer(
        name: name,
        email: email,
        phone: phone,
        password: password,
      );



      _currentUser = user;

      _status = AuthStatus.authenticated;

      _errorMessage = null;



      return true;



    } catch(e) {


      _errorMessage = _friendlyError(e);

      return false;



    } finally {

      _setLoading(false);

    }

  }





  Future<bool> resetPassword(String email) async {


    _setLoading(true);



    try {


      await _authService.sendPasswordResetEmail(email);


      _errorMessage = null;


      return true;



    } catch(e) {


      _errorMessage = _friendlyError(e);


      return false;



    } finally {


      _setLoading(false);

    }

  }





  Future<void> logout() async {


    await _authService.signOut();


    _currentUser = null;

    _status = AuthStatus.unauthenticated;


    notifyListeners();

  }




  void _setLoading(bool value) {


    _isLoading = value;

    notifyListeners();


  }





  String _friendlyError(Object e) {


    final msg = e.toString().toLowerCase();



    if (msg.contains('user-not-found')) {

      return 'No account found for this email.';

    }



    if (msg.contains('wrong-password')) {

      return 'Incorrect password.';

    }



    if (msg.contains('invalid-credential')) {

      return 'Invalid email or password.';

    }



    if (msg.contains('email-already-in-use')) {

      return 'That email is already registered.';

    }



    if (msg.contains('weak-password')) {

      return 'Password is too weak.';

    }



    if (msg.contains('invalid-email')) {

      return 'Please enter a valid email.';

    }



    if (msg.contains('User profile not found')) {

      return 'Account exists but user data is missing in Firestore.';

    }



    return 'Something went wrong. Please try again.';

  }

}