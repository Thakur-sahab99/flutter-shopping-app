import 'package:flutter/material.dart';
import 'package:frontend/models/cart_model.dart';
import 'package:frontend/services/cart_service.dart';

class CartProvider with ChangeNotifier {
  final CartService _cartService = CartService();
  Cart? _cart;
  bool _isLoading = false;

  Cart? get cart => _cart;
  bool get isLoading => _isLoading;

  Future<void> fetchCart(String token) async {
    _isLoading = true;
    notifyListeners();
    try {
      _cart = await _cartService.getCart(token);
    } catch (e) {
      // Handle error
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addToCart(String token, String productId, int quantity) async {
    try {
      _cart = await _cartService.addToCart(token, productId, quantity);
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }

  Future<void> removeFromCart(String token, String productId) async {
    try {
      _cart = await _cartService.removeFromCart(token, productId);
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }
}
