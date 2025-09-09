import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:frontend/models/wishlist_model.dart';

class WishlistService {
  final String baseUrl = 'http://localhost:5000/api'; // Adjust for your backend URL

  Future<Wishlist> getWishlist(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/wishlist'),
      headers: {'x-auth-token': token},
    );

    if (response.statusCode == 200) {
      return Wishlist.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load wishlist');
    }
  }

  Future<Wishlist> addToWishlist(String token, String productId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/wishlist'),
      headers: {
        'Content-Type': 'application/json',
        'x-auth-token': token,
      },
      body: json.encode({'productId': productId}),
    );

    if (response.statusCode == 201) {
      return Wishlist.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to add to wishlist');
    }
  }

  Future<Wishlist> removeFromWishlist(String token, String productId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/wishlist/$productId'),
      headers: {'x-auth-token': token},
    );

    if (response.statusCode == 200) {
      return Wishlist.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to remove from wishlist');
    }
  }
}
