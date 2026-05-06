import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:pay/pay.dart';
import 'package:payment_integration_e_commerce/payment_app/services.dart';

class PaymentScreens extends StatefulWidget {
  const PaymentScreens({super.key});

  @override
  State<PaymentScreens> createState() => _PaymentScreensState();
}

class _PaymentScreensState extends State<PaymentScreens> {
  bool _isloading = false;
  void makePayment() async {
    setState(() => _isloading = true);
    try {
      final data = await Services.paymentIntent(
        5000,
        "USD",
      ); //Hey stripe create a payment session for this transactoin.And in return the backend gives us a temporary unique password for this.
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: data['Client Secret'],
          merchantDisplayName: "Punjab Store",
        ),
      ); //First we ask Stripe to create a payment (PaymentIntent), then we open Stripe’s secure payment screen using the secret it gives us.”
      await Stripe.instance
          .presentPaymentSheet(); // It opens the Stripe Payment Sheet UI (a built-in secure screen) where the user can:Enter card details,Confirm payment,Complete transaction
      await FirebaseFirestore.instance.collection("transaction").add({
        "amount": 1000,
        "currency": "usd",
        "status": "success",
        "time": DateTime.now(),
      });
      showDialog(
        context: context,
        builder: (_) => AlertDialog(content: Text("Payment Successful")),
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(content: Text("Payment Failed")),
      );
    }
    setState(() => _isloading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stripe Payment")),
      body: Center(
        child: _isloading
            ? CircularProgressIndicator()
            : ElevatedButton(onPressed: makePayment, child: Text("Pay 10\$")),
      ),
    );
  }
}
