import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/repositories/auth_repository.dart';
import '../../core/di/injection_container.dart';

@lazySingleton
class AuthProvider with ChangeNotifier {
  final _authRepository = getIt<AuthRepository>();

  User? _user;
  User? get user => _user;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  AuthProvider() {
    _authRepository.userChanges.listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  // --------------------------
  // Login
  // --------------------------
  Future<bool> signIn(String email, String password) async {
    try {
      _setLoading(true);

      final user = await _authRepository.signIn(email, password);

      // Save UID
      final pref = await SharedPreferences.getInstance();
      await pref.setString("uid", user!.uid);

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  // --------------------------
  // Register
  // --------------------------
  Future<bool> signUp(String email, String password) async {
    try {
      _setLoading(true);
      final user = await _authRepository.signUp(email, password);

      final pref = await SharedPreferences.getInstance();
      await pref.setString("uid", user!.uid);

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  // --------------------------
  // Logout
  // --------------------------
  Future<void> signOut() async {
    await _authRepository.signOut();
    final pref = await SharedPreferences.getInstance();
    pref.remove("uid");
  }



  // --------------------------
  // Private Helpers
  // --------------------------

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    _isLoading = false;
    notifyListeners();
  }
}
