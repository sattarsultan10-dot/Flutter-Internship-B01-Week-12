import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/order_model.dart';
import '../providers/order_provider.dart';
import '../services/auth_service.dart';
import '../widgets/order_stepper.dart';

class OrderDetailsPage extends StatelessWidget {
  final OrderModel order;

  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<OrderProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Order Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Order ID: ${order.id}"),
            Text("Address: ${order.address}"),
            Text("Total: Rs ${order.total}"),

            const SizedBox(height: 20),

            OrderStepper(status: order.status),

            const SizedBox(height: 20),

            if (order.status == OrderStatus.pending ||
                order.status == OrderStatus.processing)
              ElevatedButton(
                onPressed: () async {
                  await provider.cancelOrder(order, AuthService().getUserId());

                  Navigator.pop(context);
                },
                child: const Text("Cancel Order"),
              ),
          ],
        ),
      ),
    );
  }
}
