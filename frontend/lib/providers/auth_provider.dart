import 'package:flutter/material.dart';
import 'package:frontend/services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  String? _token;
  bool _isLoading = false;

  String? get token => _token;
  bool get isAuthenticated => _token != null;
  bool get isLoading => _isLoading;

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      _token = await _authService.login(email, password);
    } catch (e) {
      // Handle error
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> signup(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      _token = await _authService.signup(name, email, password);
    } catch (e) {
      // Handle error
    }
    _isLoading = false;
    notifyListeners();
  }

  void logout() {
    _token = null;
    notifyListeners();
  }
}
