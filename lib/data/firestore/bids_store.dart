import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models.dart';

class BidsStore {
  final FirebaseFirestore db;
  BidsStore(this.db) { _attach(); }

  final List<Bid> _bids = [];
  StreamSubscription? _sub;

  List<Bid> bidsFor(String requestId) =>
      _bids.where((b) => b.requestId == requestId).toList();

  void _attach() {
    _sub?.cancel();
    _sub = db.collection('bids')
        .orderBy('createdAt', descending: true)
        .limit(2000)
        .snapshots()
        .listen((snap) {
      _bids
        ..clear()
        ..addAll(snap.docs.map((d) {
          final data = d.data() as Map<String, dynamic>? ?? {};
          final createdAt = (data['createdAt'] is Timestamp)
              ? (data['createdAt'] as Timestamp).toDate()
              : DateTime.now();
          return Bid(
            id: d.id,
            requestId: (data['requestId'] as String?) ?? '',
            supplierId: (data['supplierId'] as String?) ?? '',
            price: (data['price'] is num) ? (data['price'] as num).toDouble() : 0.0,
            eta: (data['eta'] as String?) ?? '',
            createdAt: createdAt,
          );
        }));
    });
  }

  Future<void> addBid({
    required String requestId,
    required String supplierId,
    required double price,
    required String eta,
  }) async {
    await db.collection('bids').doc().set({
      'requestId': requestId,
      'supplierId': supplierId,
      'price': price,
      'eta': eta,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  void dispose() => _sub?.cancel();
}