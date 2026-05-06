import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class Services {
  static Future<Map<String, dynamic>> paymentIntent(
    int amount,
    String currency,
  ) async {
    final response = await http.post(
      Uri.parse("http://YOUR_IP:3000/create-payment-intent"),
      headers: {'Content-Type': "application/json"},
      body: jsonEncode({'amount': amount, "currency": currency}),
    );
    return jsonDecode(response.body);
  }
}
