import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:frontend/models/cart_model.dart';

class CartService {
  final String baseUrl = 'http://localhost:5000/api'; // Adjust for your backend URL

  Future<Cart> getCart(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/cart'),
      headers: {'x-auth-token': token},
    );

    if (response.statusCode == 200) {
      return Cart.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load cart');
    }
  }

  Future<Cart> addToCart(String token, String productId, int quantity) async {
    final response = await http.post(
      Uri.parse('$baseUrl/cart'),
      headers: {
        'Content-Type': 'application/json',
        'x-auth-token': token,
      },
      body: json.encode({'productId': productId, 'quantity': quantity}),
    );

    if (response.statusCode == 201) {
      return Cart.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to add to cart');
    }
  }

  Future<Cart> removeFromCart(String token, String productId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/cart/$productId'),
      headers: {'x-auth-token': token},
    );

    if (response.statusCode == 200) {
      return Cart.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to remove from cart');
    }
  }
}
