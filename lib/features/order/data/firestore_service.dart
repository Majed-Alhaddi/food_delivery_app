// Owned order reads and writes. Sorting stays on the client to avoid an index.
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;

import 'package:food_delivery_app/features/order/models/order.dart';

class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get ordersCollection =>
      _firestore.collection('orders');

  Future<String> createOrder({
    required String userId,
    required List<OrderItem> items,
    required double subtotal,
    required double deliveryFee,
    required double total,
    required String address,
    required String receiptText,
  }) async {
    final doc = await ordersCollection.add(<String, Object?>{
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'total': total,
      'address': address,
      'receiptText': receiptText,
      'createdAt': FieldValue.serverTimestamp(),
      'status': OrderStatus.preparing.name,
    });
    return doc.id;
  }

  Stream<List<Order>> watchUserOrders(String userId) {
    return ordersCollection.where('userId', isEqualTo: userId).snapshots().map((
      snapshot,
    ) {
      final orders = snapshot.docs.map(Order.fromDocument).toList()
        ..sort((a, b) => b.sortKey.compareTo(a.sortKey));
      return orders;
    });
  }

  Future<void> deleteOrder(String orderId) =>
      ordersCollection.doc(orderId).delete();
}
