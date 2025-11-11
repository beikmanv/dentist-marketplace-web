import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';

class AppUserRepository {
  final FirebaseFirestore _firestore;

  AppUserRepository(this._firestore);

  Stream<AppUser?> streamUserById(String id) {
    final docRef = _firestore.collection('users').doc(id);

    // Return a reactive stream of AppUser
    return docRef.snapshots().map((snap) {
      if (!snap.exists || snap.data() == null) return null;
      return AppUser.fromJson(snap.data()!);
    });
  }
}
