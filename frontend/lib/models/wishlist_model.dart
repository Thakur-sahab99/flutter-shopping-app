import 'package:frontend/models/product_model.dart';

class Wishlist {
  final List<Product> products;

  Wishlist({required this.products});

  factory Wishlist.fromJson(Map<String, dynamic> json) {
    return Wishlist(
      products: (json['products'] as List)
          .map((product) => Product.fromJson(product))
          .toList(),
    );
  }
}
