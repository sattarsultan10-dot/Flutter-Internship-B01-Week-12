import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';
import '../services/auth_service.dart';
import '../widgets/order_tile.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  @override
  void initState() {
    super.initState();

    final userId = AuthService().getUserId();

    Future.microtask(() {
      Provider.of<OrderProvider>(context, listen: false).fetchUserOrder(userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<OrderProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Orders")),
      body: RefreshIndicator(
        onRefresh: () => provider.fetchUserOrder(AuthService().getUserId()),
        child: ListView.builder(
          itemCount: provider.orders.length,
          itemBuilder: (context, index) {
            return OrderTile(order: provider.orders[index]);
          },
        ),
      ),
    );
  }
}
