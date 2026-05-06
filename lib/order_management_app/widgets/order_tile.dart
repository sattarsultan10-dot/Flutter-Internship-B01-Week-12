import 'package:flutter/material.dart';
import '../model/order_model.dart';
import '../pages/order_details_page.dart';
import 'status_badge.dart';

class OrderTile extends StatelessWidget {
  final OrderModel order;

  const OrderTile({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text("Order#: ${order.id.substring(0, 6)}"),
      subtitle: Text("Total Rs: ${order.total}"),
      trailing: StatusBadge(status: order.status),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OrderDetailsPage(order: order), // ✅ PASS DATA
          ),
        );
      },
    );
  }
}
