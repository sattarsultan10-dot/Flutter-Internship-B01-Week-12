import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/e_commerce_cart_app/model/cart_model.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  //  Add to cart
  void addToCart(CartItem item) {
    int index = _items.indexWhere((e) => e.id == item.id);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(item);
    }

    notifyListeners();
  }

  //  Increase quantity
  void increment(String id) {
    _items.firstWhere((e) => e.id == id).quantity++;
    notifyListeners();
  }

  //  Decrease quantity
  void decrement(String id) {
    final item = _items.firstWhere((e) => e.id == id);

    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.removeWhere((e) => e.id == id);
    }

    notifyListeners();
  }

  //  subtotal
  double get subtotal {
    return _items.fold(0, (sum, item) {
      return sum + (item.price * item.quantity);
    });
  }

  // tax (10%)
  double get tax => subtotal * 0.10;

  //  shipping
  double get shipping => subtotal > 500 ? 0 : 50;

  //  discount
  double _discount = 0;

  void applyDiscount(String code) {
    if (code == "SAVE10") {
      _discount = subtotal * 0.10;
    } else {
      _discount = 0;
    }
    notifyListeners();
  }

  double get discount => _discount;

  //  total
  double get total => subtotal + tax + shipping - discount;

  //  clear cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
