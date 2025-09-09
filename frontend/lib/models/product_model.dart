class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double discount;
  final String category;
  final List<String> images;
  final List<String> sizes;
  final List<String> colors;
  final double averageRating;
  final int ratingCount;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
    required this.category,
    required this.images,
    required this.sizes,
    required this.colors,
    required this.averageRating,
    required this.ratingCount,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      discount: json['discount'].toDouble(),
      category: json['category'],
      images: List<String>.from(json['images']),
      sizes: List<String>.from(json['sizes']),
      colors: List<String>.from(json['colors']),
      averageRating: json['ratings']['average'].toDouble(),
      ratingCount: json['ratings']['count'],
      stock: json['stock'],
    );
  }
}
