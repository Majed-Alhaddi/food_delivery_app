// Saves the generated receipt text to the orders collection.
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference get ordersCollection => _firestore.collection('orders');

  Future<void> saveOrder(String receipt) {
    return ordersCollection.add(<String, Object?>{
      'date': DateTime.now(),
      'order': receipt,
    });
  }
}
