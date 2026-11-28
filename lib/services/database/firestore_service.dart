import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  // get collection of orders
  final CollectionReference ordersCollection = FirebaseFirestore.instance
      .collection('orders');

  // save order to firestore
  Future<void> saveOrder(String receipt) async {
    await ordersCollection.add(
      {
        'date': DateTime.now(),
        'order': receipt,
      }
    );
  }
  //
}
