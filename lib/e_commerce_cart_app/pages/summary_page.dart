import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/pages/success_page.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class OrderSummaryPage extends StatelessWidget {
  const OrderSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Order Summary")),
      body: Column(
        children: [
          Text("Total: ${cart.total}"),

          ElevatedButton(
            onPressed: () {
              cart.clearCart();

              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrderSuccessPage()),
              );
            },
            child: const Text("Place Order"),
          ),
        ],
      ),
    );
  }
}
