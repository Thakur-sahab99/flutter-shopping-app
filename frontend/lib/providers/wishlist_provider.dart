import 'package:flutter/material.dart';
import 'package:frontend/models/wishlist_model.dart';
import 'package:frontend/services/wishlist_service.dart';

class WishlistProvider with ChangeNotifier {
  final WishlistService _wishlistService = WishlistService();
  Wishlist? _wishlist;
  bool _isLoading = false;

  Wishlist? get wishlist => _wishlist;
  bool get isLoading => _isLoading;

  Future<void> fetchWishlist(String token) async {
    _isLoading = true;
    notifyListeners();
    try {
      _wishlist = await _wishlistService.getWishlist(token);
    } catch (e) {
      // Handle error
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addToWishlist(String token, String productId) async {
    try {
      _wishlist = await _wishlistService.addToWishlist(token, productId);
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }

  Future<void> removeFromWishlist(String token, String productId) async {
    try {
      _wishlist = await _wishlistService.removeFromWishlist(token, productId);
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }
}
