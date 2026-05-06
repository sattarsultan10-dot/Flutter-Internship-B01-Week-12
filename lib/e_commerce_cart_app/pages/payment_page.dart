import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/pages/summary_page.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String selected = "COD";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),
      body: Column(
        children: [
          RadioListTile(
            title: const Text("Cash on Delivery"),
            value: "COD",
            groupValue: selected,
            onChanged: (v) => setState(() => selected = v!),
          ),
          RadioListTile(
            title: const Text("Card"),
            value: "CARD",
            groupValue: selected,
            onChanged: (v) => setState(() => selected = v!),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrderSummaryPage()),
              );
            },
            child: const Text("Review Order"),
          ),
        ],
      ),
    );
  }
}
