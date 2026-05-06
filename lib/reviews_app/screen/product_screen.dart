import 'package:flutter/material.dart';
import '../widgets/review_form.dart';
import '../widgets/review_list.dart';

class ProductScreen extends StatelessWidget {
  final String productId = "product1";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Reviews")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ReviewForm(productId: productId),
            ReviewList(productId: productId),
          ],
        ),
      ),
    );
  }
}
