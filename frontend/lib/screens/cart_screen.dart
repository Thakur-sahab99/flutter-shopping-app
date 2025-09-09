import 'package:flutter/material.dart';
import 'package:frontend/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
      ),
      body: Consumer<CartProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.cart == null || provider.cart!.items.isEmpty) {
            return const Center(child: Text('Your cart is empty.'));
          }

          return ListView.builder(
            itemCount: provider.cart!.items.length,
            itemBuilder: (ctx, i) {
              final item = provider.cart!.items[i];
              return ListTile(
                leading: Image.network(
                  item.product.images.isNotEmpty
                      ? item.product.images[0]
                      : 'https://via.placeholder.com/150',
                ),
                title: Text(item.product.name),
                subtitle: Text('Quantity: ${item.quantity}'),
                trailing: Text('\$${item.product.price * item.quantity}'),
              );
            },
          );
        },
      ),
    );
  }
}
