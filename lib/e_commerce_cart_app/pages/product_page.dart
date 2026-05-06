import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/model/cart_model.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/pages/cart_page.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/product_data.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartPage()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (_, index) {
          final product = products[index];

          return ListTile(
            title: Text(product.name),
            subtitle: Text("Rs ${product.price}"),
            trailing: ElevatedButton(
              onPressed: () {
                cart.addToCart(
                  CartItem(
                    id: product.id,
                    name: product.name,
                    price: product.price,
                  ),
                );
              },
              child: const Text("Add"),
            ),
          );
        },
      ),
    );
  }
}
