import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:synapse/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final bool _firebaseReady;
  AuthProvider(this._firebaseReady);

  User? _user;
  User? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get firebaseReady => _firebaseReady;

  bool _loading = false;
  bool get loading => _loading;

  String? _error;
  String? get error => _error;

  void checkAuthState() {
    if (!_firebaseReady) return;
    _user = AuthService.currentUser;
    notifyListeners();
    AuthService.authStream.listen((u) {
      _user = u;
      notifyListeners();
    });
  }

  Future<bool> signUpEmail(String email, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      await AuthService.signUpEmail(email, password);
      _user = AuthService.currentUser;
      _loading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _error = e.message;
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signInEmail(String email, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      await AuthService.signInEmail(email, password);
      _user = AuthService.currentUser;
      _loading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _error = e.message;
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signInGoogle() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final cred = await AuthService.signInGoogle();
      if (cred == null) {
        _loading = false;
        notifyListeners();
        return false;
      }
      _user = cred.user;
      _loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> resetPassword(String email) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      await AuthService.resetPassword(email);
    } on FirebaseAuthException catch (e) {
      _error = e.message;
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> signOut() async {
    await AuthService.signOut();
    _user = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}