import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:payment_integration_e_commerce/firebase_options.dart';
import 'package:payment_integration_e_commerce/reviews_app/screen/product_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reviews App',
      debugShowCheckedModeBanner: false,
      home: ProductScreen(),
    );
  }
}
