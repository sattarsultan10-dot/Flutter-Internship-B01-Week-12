import 'package:cloud_firestore/cloud_firestore.dart';

enum OrderStatus { pending, processing, shipping, delivered, cancelled }

class OrderModel {
  final String id;
  final List<String> items;
  final double total;
  final String address;
  final OrderStatus status;

  OrderModel({
    required this.id,
    required this.items,
    required this.total,
    required this.address,
    required this.status,
  });

  factory OrderModel.fromMap(String id, Map<String, dynamic> data) {
    return OrderModel(
      id: id,
      items: List<String>.from(data["items"]),
      total: (data["total"] as num).toDouble(),
      address: data["address"],
      status: OrderStatus.values[data["status"]],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "items": items,
      "total": total,
      "address": address,
      "status": status.index,
    };
  }
}
