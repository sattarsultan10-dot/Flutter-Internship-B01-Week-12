import 'package:flutter/material.dart';
import '../model/order_model.dart';
import '../services/firestore_service.dart';

class OrderProvider with ChangeNotifier {
  final FirestoreService _service = FirestoreService();

  List<OrderModel> _orders = [];
  List<OrderModel> get orders => _orders;

  Future<void> fetchUserOrder(String userId) async {
    _orders = await _service.fetchOrders(userId);
    notifyListeners();
  }

  Future<void> cancelOrder(OrderModel order, String userId) async {
    if (order.status == OrderStatus.pending ||
        order.status == OrderStatus.processing) {
      await _service.updateOrderStatus(order.id, OrderStatus.cancelled.index);
    }
    _orders = await _service.fetchOrders(userId);
    notifyListeners();
  }
}
