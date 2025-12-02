import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/profile.dart';
import 'package:dental_marketplace_models/models/user.dart' as u;
import 'package:dental_marketplace_models/schema.dart' show db, $AppSchemaODM;
import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:firestore_odm/firestore_odm.dart';
import 'package:flutter/widgets.dart';

class UserRepository {
  final _auth = FirebaseAuth.instance;

  u.FirebaseUser? get currentUser =>
      _auth.currentUser == null ? null : u.FirebaseUser(_auth.currentUser!);

  Stream<u.FirebaseUser?> authStateChanges() => _auth
      .authStateChanges()
      .asyncMap((raw) => raw == null ? null : u.FirebaseUser(raw));

  Stream<u.User?> streamUserById(String id) {
    return db.users(id).stream;
  }

  Stream<u.User?> streamUser(u.FirebaseUser user) {
    return streamUserById(user.raw.uid);
  }

  Stream<List<u.User>?> streamDentists() {
    return db.users
        .where(($) => ($.role(isEqualTo: UserRole.dentist)))
        .orderBy(($) => ($.name, $.createdAt(descending: true)))
        .stream;
  }

  Stream<List<u.User>?> streamLabs() {
    return db.users
        .where(($) => ($.role(isEqualTo: UserRole.lab)))
        .orderBy(($) => ($.profile.averageRating(descending: true), $.name))
        .stream;
  }

  Stream<List<u.User>?> streamSuppliers() {
    return db.users
        .where(($) => ($.role(isEqualTo: UserRole.supplier)))
        .orderBy(($) => ($.profile.averageRating(descending: true), $.name))
        .stream;
  }

  Future<u.User?> fetchUser(
    u.FirebaseUser user, {
    String? name,
    UserRole? role,
  }) async {
    u.User? dbUser = await db.users(user.raw.uid).get();

    if (dbUser == null) {
      await db.users.insert(u.User(
        id: user.raw.uid,
        createdAt: FirestoreODM.serverTimestamp,
        updatedAt: FirestoreODM.serverTimestamp,
        name: name ?? user.raw.displayName ?? "Anonymous user",
        email: user.raw.email ?? '',
        role: role ?? UserRole.dentist,
        profile: Profile(
          name: name ?? user.raw.displayName ?? "Anonymous user",
        ),
        lastLogin: FirestoreODM.serverTimestamp,
      ));
    } else {
      await db
          .users(user.raw.uid)
          .patch(($) => [$.lastLogin.serverTimestamp()]);
    }

    await Future.delayed(Duration(seconds: 3));

    // Fetch the document
    dbUser = await db.users(user.raw.uid).get();

    return dbUser;
  }

  Future<void> updateUser({
    required String id,
    required Function(u.User) updateWith,
  }) async {
    final userDoc = db.users(id);

    return await userDoc.modify((user) => updateWith(user));
  }

  Future<auth.UserCredential> signInWithEmail(
    String email,
    String password,
  ) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    if (cred.user != null) {
      await fetchUser(u.FirebaseUser(cred.user!));
    }

    return cred;
  }

  Future<void> signOut() => _auth.signOut();
}
