import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  String? _userEmail;
  bool _isLoggedIn = false;

  String? get userEmail => _userEmail;
  bool get isLoggedIn => _isLoggedIn;

  // Mock login
  bool login(String email, String password) {
    if (email.isNotEmpty && password.isNotEmpty) {
      _userEmail = email;
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  // Mock signup
  bool signup(String name, String email, String password) {
    if (name.isNotEmpty && email.isNotEmpty && password.isNotEmpty) {
      _userEmail = email;
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _userEmail = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}
