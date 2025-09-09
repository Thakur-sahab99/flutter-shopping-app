import 'package:flutter/material.dart';
import 'package:frontend/providers/wishlist_provider.dart';
import 'package:provider/provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Wishlist'),
      ),
      body: Consumer<WishlistProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.wishlist == null || provider.wishlist!.products.isEmpty) {
            return const Center(child: Text('Your wishlist is empty.'));
          }

          return ListView.builder(
            itemCount: provider.wishlist!.products.length,
            itemBuilder: (ctx, i) {
              final product = provider.wishlist!.products[i];
              return ListTile(
                leading: Image.network(
                  product.images.isNotEmpty
                      ? product.images[0]
                      : 'https://via.placeholder.com/150',
                ),
                title: Text(product.name),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    // Remove from wishlist
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
