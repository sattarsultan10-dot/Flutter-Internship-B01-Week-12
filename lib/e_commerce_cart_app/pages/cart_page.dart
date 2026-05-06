import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/pages/address_page.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final TextEditingController codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final item = cart.items[index];

                return ListTile(
                  title: Text(item.name),
                  subtitle: Text("Rs ${item.price}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => cart.decrement(item.id),
                        icon: const Icon(Icons.remove),
                      ),
                      Text("${item.quantity}"),
                      IconButton(
                        onPressed: () => cart.increment(item.id),
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          //  discount
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: codeController,
              decoration: const InputDecoration(
                labelText: "Discount Code",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          ElevatedButton(
            onPressed: () {
              cart.applyDiscount(codeController.text);
            },
            child: const Text("Apply Code"),
          ),

          //  summary
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text("Subtotal: ${cart.subtotal}"),
                Text("Tax: ${cart.tax}"),
                Text("Shipping: ${cart.shipping}"),
                Text("Discount: ${cart.discount}"),
                Text("Total: ${cart.total}"),
              ],
            ),
          ),

          //  next step
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddressPage()),
              );
            },
            child: const Text("Checkout"),
          ),
        ],
      ),
    );
  }
}
