import 'dart:async';

import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/user.dart' as u;
import 'package:dental_marketplace_models/repositories/user_repository.dart'
    as u_repo;
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_providers.g.dart';

// User repository provider
@riverpod
u_repo.UserRepository userRepository(Ref ref) => u_repo.UserRepository();

@Riverpod(dependencies: [userRepository], keepAlive: true)
Stream<u.FirebaseUser?> firebaseUser(Ref ref) {
  final repo = ref.watch(userRepositoryProvider);
  return repo.authStateChanges();
}

@Riverpod(dependencies: [userRepository, firebaseUser], keepAlive: true)
Stream<u.User?> currentUser(Ref ref) async* {
  final repo = ref.watch(userRepositoryProvider);

  // Listen to the firebase user stream using ref.watch
  final firebaseAsync = ref.watch(firebaseUserProvider);

  yield* firebaseAsync.when(
    data: (fbUser) {
      if (fbUser == null) {
        // Return a stream that immediately emits null
        return Stream.value(null);
      } else {
        // Return the inner stream of the user document
        return repo.streamUser(fbUser);
      }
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

// App locale
@riverpod
Locale locale(Ref ref) => const Locale('en');

// User controller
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
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> signOut() async {
    await _repo.signOut();
  }

  Future<u.User?> fetchUser(
    u.FirebaseUser user, {
    String? name,
    UserRole? role,
  }) async => await _repo.fetchUser(user, name: name, role: role);

  Future<void> switchRole({required String id, required UserRole role}) async =>
      await _repo.updateUser(
        id: id,
        updateWith: (u) => u.copyWith(role: role),
      );
}
