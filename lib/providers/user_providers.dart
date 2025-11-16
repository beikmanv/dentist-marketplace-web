import 'dart:async';

import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/user.dart' as u;
import 'package:dental_marketplace_models/repositories/user_repository.dart' as u_repo;
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;

part 'user_providers.g.dart';

@riverpod
u_repo.UserRepository userRepository(Ref ref) => u_repo.UserRepository();

@Riverpod(dependencies: [userRepository])
Stream<auth.User?> firebaseUser(Ref ref) {
  final repo = ref.watch(userRepositoryProvider);
  final Stream<auth.User?> stream = repo.authStateChanges();
  return stream;
}

@Riverpod(dependencies: [userRepository, firebaseUser])
Stream<u.User?> currentUser(Ref ref) {
  final repo = ref.watch(userRepositoryProvider);
  final AsyncValue<auth.User?> firebaseUserAsync = ref.watch(firebaseUserProvider as ProviderListenable<AsyncValue<auth.User?>>);

  return firebaseUserAsync.when(
    data: (firebaseUser) {
      if (firebaseUser == null) return const Stream.empty();

      return repo.streamUser(firebaseUser);
    },
    loading: () => const Stream.empty(),
    error: (_, _) => const Stream.empty(),
  );
}

@Riverpod(dependencies: [userRepository])
Stream<u.User?> userById(Ref ref, String id) {
  final repo = ref.watch(userRepositoryProvider);
  return repo.streamUserById(id);
}

@Riverpod(dependencies: [userRepository])
Stream<List<u.User>?> dentists(Ref ref) {
  final repo = ref.watch(userRepositoryProvider);
  return repo.streamDentists();
}

@Riverpod(dependencies: [userRepository])
Stream<List<u.User>?> labs(Ref ref) {
  final repo = ref.watch(userRepositoryProvider);
  return repo.streamLabs();
}

@Riverpod(dependencies: [userRepository])
Stream<List<u.User>?> suppliers(Ref ref) {
  final repo = ref.watch(userRepositoryProvider);
  return repo.streamSuppliers();
}

@riverpod
Locale locale(Ref ref) => const Locale('en');

@riverpod
class UserController extends _$UserController {
  late final u_repo.UserRepository _repo;

  @override
  Future<u.User?> build() async {
    _repo = ref.watch(userRepositoryProvider);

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

  Future<u.User?> fetchUser(auth.User user, {String? name, UserRole? role}) async => await _repo.fetchUser(user, name: name, role: role);
}
