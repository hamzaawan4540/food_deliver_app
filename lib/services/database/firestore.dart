import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  // get collection of oreders
  final CollectionReference orders = FirebaseFirestore.instance.collection(
    'orders',
  );

  // save order to db
  Future<void> savedOrderToDatabase(String receipt) async {
    await orders.add({'date': DateTime.now(),
    'order' : receipt,
    // add more field as necessary 
    });
  }
}
