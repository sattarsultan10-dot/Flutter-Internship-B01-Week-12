import 'package:flutter/material.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "🎉 Order Placed Successfully!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
