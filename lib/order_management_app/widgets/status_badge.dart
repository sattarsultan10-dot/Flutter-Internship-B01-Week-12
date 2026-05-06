import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/order_management_app/model/order_model.dart';

class StatusBadge extends StatelessWidget {
  final OrderStatus status;
  const StatusBadge({super.key, required this.status});

  @override
  Color getColor() {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.processing:
        return Colors.blue;
      case OrderStatus.shipping:
        return Colors.purple;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
    }
  }

  Widget build(BuildContext context) {
    return Chip(
      label: Text(status.name.toUpperCase()),
      backgroundColor: getColor(),
    );
  }
}
