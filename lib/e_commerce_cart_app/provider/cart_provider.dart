import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/model/cart_model.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  String _couponCode = "";

  // Add to cart
  void addToCart(CartItem item) {
    int index = _items.indexWhere((e) => e.id == item.id);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(item);
    }

    notifyListeners();
  }

  // Increase quantity
  void increment(String id) {
    _items.firstWhere((e) => e.id == id).quantity++;
    notifyListeners();
  }

  // Decrease quantity
  void decrement(String id) {
    final item = _items.firstWhere((e) => e.id == id);

    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.removeWhere((e) => e.id == id);
    }

    notifyListeners();
  }

  // Subtotal
  double get subtotal {
    return _items.fold(0, (sum, item) {
      return sum + (item.price * item.quantity);
    });
  }

  // Tax
  double get tax => subtotal * 0.10;

  // Shipping
  double get shipping {
    if (subtotal == 0) return 0;
    return subtotal > 500 ? 0 : 50;
  }

  // Apply coupon
  void applyDiscount(String code) {
    _couponCode = code;
    notifyListeners();
  }

  // Discount
  double get discount {
    if (_couponCode == "SAVE10") {
      return subtotal * 0.10;
    }
    return 0;
  }

  // Total
  double get total => subtotal + tax + shipping - discount;

  // Clear cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
