import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/profile.dart';
import 'package:dental_marketplace_models/models/user.dart' as u;
import 'package:dental_marketplace_models/schema.dart' show db, $AppSchemaODM;
import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:firestore_odm/firestore_odm.dart';

class UserRepository {
  final _auth = FirebaseAuth.instance;

  auth.User? get currentUser => _auth.currentUser;

  Stream<auth.User?> authStateChanges() => _auth.authStateChanges();

  Stream<u.User?> streamUserById(String id) {
    return db.users(id).stream;
  }

  Stream<u.User?> streamUser(auth.User user) {
    return streamUserById(user.uid);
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
    auth.User user, {
    String? name,
    UserRole? role,
  }) async {
    u.User? userDoc = await db.users(user.uid).get();

    if (userDoc == null) {
      await db.users.insert(
        u.User(
          id: user.uid,
          createdAt: FirestoreODM.serverTimestamp,
          updatedAt: FirestoreODM.serverTimestamp,
          name: name ?? user.displayName ?? "Anonymous user",
          email: user.email ?? '',
          role: role ?? UserRole.dentist,
          profile: Profile(name: name ?? user.displayName ?? "Anonymous user"),
        ),
      );
    }

    await Future.delayed(Duration(seconds: 3));

    // Fetch the document
    userDoc = await db.users(user.uid).get();

    return userDoc;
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
      await fetchUser(cred.user!);
      await Future.delayed(Duration(seconds: 3));
      await db
          .users(cred.user!.uid)
          .patch(($) => [$.lastLogin.serverTimestamp()]);
    }

    return cred;
  }

  Future<void> signOut() => _auth.signOut();
}
