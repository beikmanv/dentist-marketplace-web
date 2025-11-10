import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthRepository(this._auth, this._firestore);

  User? get currentUser => _auth.currentUser;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Stream<AppUser?> streamAppUser(User user) {
    final docRef = _firestore.collection('users').doc(user.uid);

    // Update Firestore to reflect Firebase Auth user
    docRef.set({
      'id': user.uid,
      'name': user.displayName ?? '—',
      'email': user.email ?? '',
    }, SetOptions(merge: true));

    // Return a reactive stream of AppUser
    return docRef.snapshots().map((snap) {
      if (!snap.exists || snap.data() == null) return null;
      return AppUser.fromJson(snap.data()!);
    });
  }

  Future<AppUser?> fetchUser(User user) async {
    final docRef = _firestore.collection('users').doc(user.uid);

    // Update Firestore to reflect Firebase Auth user
    await docRef.set({
      'id': user.uid,
      'name': user.displayName ?? '—',
      'email': user.email ?? '',
    }, SetOptions(merge: true));

    // Fetch the document
    final snap = await docRef.get();
    if (!snap.exists || snap.data() == null) return null;

    return AppUser.fromJson(snap.data()!);
  }

  Future<void> updateUser(AppUser user) {
    return _firestore.collection('users').doc(user.id).set(user.toJson());
  }

  Future<UserCredential> signInWithEmail(String email, String password) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signOut() => _auth.signOut();
}
