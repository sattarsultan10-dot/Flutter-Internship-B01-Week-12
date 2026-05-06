import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/pages/cart_page.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/pages/product_page.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/provider/cart_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ProductPage(),
      ),
    );
  }
}
