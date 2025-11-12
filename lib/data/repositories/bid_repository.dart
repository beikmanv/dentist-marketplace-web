import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dental_marketplace_mvp/data/models/bid.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';

class BidRepository {
  final FirebaseFirestore _firestore;

  BidRepository(this._firestore);

  Stream<List<Bid>> streamBidsForRequestItem(RequestItem item) {
    final col = _firestore.collection('bids');
    final requestRef = FieldPath(['request', 'id']);
    
    return col
        .where(requestRef, isEqualTo: item.id)
        .orderBy('price')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Bid.fromJson(doc.data())).toList(),
        );
  }
}
