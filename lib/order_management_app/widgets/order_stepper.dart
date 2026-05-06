import 'package:flutter/material.dart';
import '../model/order_model.dart';

class OrderStepper extends StatelessWidget {
  final OrderStatus status;

  const OrderStepper({super.key, required this.status});

  int getStepIndex() {
    switch (status) {
      case OrderStatus.pending:
        return 0;
      case OrderStatus.processing:
        return 1;
      case OrderStatus.shipping:
        return 2;
      case OrderStatus.delivered:
        return 3;
      case OrderStatus.cancelled:
        return 0; // optional handling
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stepper(
      currentStep: getStepIndex(),
      controlsBuilder: (_, __) => const SizedBox(), // remove buttons
      steps: [
        Step(
          title: const Text("Pending"),
          content: const SizedBox(),
          isActive: status.index >= 0,
        ),
        Step(
          title: const Text("Processing"),
          content: const SizedBox(),
          isActive: status.index >= 1,
        ),
        Step(
          title: const Text("Shipping"),
          content: const SizedBox(),
          isActive: status.index >= 2,
        ),
        Step(
          title: const Text("Delivered"),
          content: const SizedBox(),
          isActive: status.index >= 3,
        ),
      ],
    );
  }
}