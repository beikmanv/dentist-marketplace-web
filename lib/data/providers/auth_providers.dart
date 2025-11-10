import 'dart:async';

import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(FirebaseAuth.instance, FirebaseFirestore.instance);
});

final firebaseUserProvider = StreamProvider<User?>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return repo.authStateChanges();
});

final appUserProvider = StreamProvider<AppUser?>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  final firebaseUserAsync = ref.watch(firebaseUserProvider);

  return firebaseUserAsync.when(
    data: (firebaseUser) {
      if (firebaseUser == null) return const Stream.empty();
      
      return repo.streamAppUser(firebaseUser);
    },
    loading: () => const Stream.empty(),
    error: (_, __) => const Stream.empty(),
  );
});

class AuthController extends AsyncNotifier<AppUser?> {
  late final AuthRepository _repo;

  @override
  FutureOr<AppUser?> build() async {
    _repo = ref.watch(authRepositoryProvider);

    // Use the public getter instead of _auth
    final user = _repo.currentUser;
    if (user == null) return null;

    return _repo.fetchUser(user);
  }

  Future<void> signIn(String email, String password) async {
    state = const AsyncLoading();
    try {
      await _repo.signInWithEmail(email, password);
      // state updates automatically via appUserProvider
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> signOut() async {
    await _repo.signOut();
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, AppUser?>(
  AuthController.new,
);
