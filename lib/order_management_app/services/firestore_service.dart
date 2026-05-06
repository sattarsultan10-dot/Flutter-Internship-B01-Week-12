import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:payment_integration_e_commerce/order_management_app/model/order_model.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;
  Future<List<OrderModel>> fetchOrders(String userId) async {
    final snapshot = await _db
        .collection("orders")
        .where("userId", isEqualTo: userId)
        .get();
    return snapshot.docs
        .map((doc) => OrderModel.fromMap(doc.id, doc.data()))
        .toList();
  }

  Future<void> updateOrderStatus(String orderId, int status) async {
    await _db.collection("orders").doc(orderId).update({"status": status});
  }
}
