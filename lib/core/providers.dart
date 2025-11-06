// lib/core/providers.dart
import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart' show Locale;
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:latlong2/latlong.dart';
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';

import '../data/repository.dart';
import '../data/firestore_repo.dart';
import '../data/models.dart';

// Single source of truth for the repo
final repoProvider = Provider<Repository>((ref) => FirestoreRepo());

// Dentist home hero image (optional UI state)
final heroImageProvider = StateProvider<String?>((ref) => null);
final heroImageBytesProvider = StateProvider<Uint8List?>((ref) => null);

// Signed-in app user
final currentUserProvider = StateProvider<AppUser?>((ref) => null);

// Watches the current Firebase Auth user (for sign-in / sign-out)
final firebaseUserProvider = StreamProvider<User?>(
      (ref) => FirebaseAuth.instance.authStateChanges(),
);

// INTERNAL: live stream of AppUser from Firestore (do not use directly in UI)
final _userDocStreamProvider = StreamProvider<AppUser?>((ref) {
  final auth = ref.watch(firebaseUserProvider);
  return auth.when(
    data: (u) {
      if (u == null) return const Stream<AppUser?>.empty();
      final doc = FirebaseFirestore.instance.collection('users').doc(u.uid);
      return doc.snapshots().map((snap) {
        if (!snap.exists) return null;
        final data = snap.data()!;
        final roleStr = (data['role'] as String?)?.toLowerCase() ?? 'dentist';
        final role = Role.values.firstWhere(
          (r) => r.name == roleStr,
          orElse: () => Role.dentist,
        );
        final double? lat = (data['lat'] as num?)?.toDouble();
        final double? lng = (data['lng'] as num?)?.toDouble();
        return AppUser(
          id: snap.id,
          name: (data['name'] as String?) ?? (data['email'] as String?) ?? 'User',
          email: (data['email'] as String?) ?? '',
          role: role,
          location: (lat != null && lng != null)
              ? LatLng(lat, lng)
              : const LatLng(41.0082, 28.9784),
          rating: (data['rating'] is num) ? (data['rating'] as num).toDouble() : null,
          about: data['about'] as String?,
        );
      });
    },
    loading: () => const Stream<AppUser?>.empty(),
    error: (_, __) => const Stream<AppUser?>.empty(),
  );
});

/// Binder: keeps currentUserProvider (StateProvider) in sync with Firebase+Firestore.
final authBinderProvider = Provider<void>((ref) {
  // Keep StateProvider<AppUser?> in sync with Firestore stream
  ref.listen<AsyncValue<AppUser?>>(_userDocStreamProvider, (prev, next) {
    final value = next.valueOrNull; // null during loading/error; AppUser? otherwise
    ref.read(currentUserProvider.notifier).state = value;
    if (value != null) {
      debugPrint('👤 currentUser synced: role=${value.role.name} email=${value.email}');
    } else {
      debugPrint('👤 currentUser cleared');
    }
  });
});

// All requests
final requestsProvider = Provider<List<RequestItem>>(
      (ref) => ref.read(repoProvider).requests,
);

// Bids & Chat
final bidsForProvider = Provider.family<List<Bid>, String>(
      (ref, requestId) => ref.read(repoProvider).bidsFor(requestId),
);
final chatForProvider = Provider.family<List<ChatMessage>, String>(
      (ref, requestId) => ref.read(repoProvider).chatFor(requestId),
);

// Labs list (users with role == laboratory)
final labsProvider = Provider<List<AppUser>>(
      (ref) => ref.read(repoProvider).users.where((u) => u.role == Role.lab).toList(),
);

// Lab by ID
final labByIdProvider = Provider.family<AppUser, String>((ref, id) {
  return ref
      .read(repoProvider)
      .users
      .firstWhere((u) => u.id == id && u.role == Role.lab);
});

// Dentist → labwork requests only
final labRequestsForDentistProvider = Provider.family<List<RequestItem>, String>(
      (ref, dentistId) => ref
      .read(repoProvider)
      .requests
      .where((r) => r.type == RequestType.labwork && r.dentistId == dentistId)
      .toList(),
);

// LAB: inbox + stage
final labInboxProvider = Provider.family<List<RequestItem>, String>((ref, labId) {
  final repo = ref.read(repoProvider);
  return repo.requests
      .where((r) =>
          r.type == RequestType.labwork &&
          r.targetId == labId &&
          r.status == RequestStatus.requested)
      .toList();
});

final labCaseStageProvider =
Provider.family<LabCaseStage, String>((ref, requestId) {
  final repo = ref.read(repoProvider);
  return repo.labCaseStageOf(requestId);
});

// Locale (kept in sync by app_actions)
final localeProvider = StateProvider<Locale>((ref) => const Locale('en'));

// Firebase auth state provider (used by router)
final authStateProvider = StreamProvider<User?>(
      (ref) => FirebaseAuth.instance.authStateChanges(),
);

// After successful sign-in and user doc fetch:
Future<void> setSignedInUser(
  WidgetRef ref, {
  required String uid,
  String? email,
  String? name,
}) async {
  debugPrint('🔐 setSignedInUser uid=$uid email=$email');

  final users = FirebaseFirestore.instance.collection('users');
  final docRef = users.doc(uid);

  // Fetch or create the user document
  final snap = await docRef.get();
  Map<String, dynamic> data;
  if (!snap.exists) {
    data = {
      'email': email ?? '',
      'name': name ?? (email != null ? email.split('@').first : 'User'),
      'role': 'dentist', // sensible default
      'createdAt': FieldValue.serverTimestamp(),
    };
    await docRef.set(data, SetOptions(merge: true));
    debugPrint('🆕 Created user doc for $uid');
  } else {
    data = snap.data() ?? <String, dynamic>{};
  }

  // Role mapping with safe fallback
  final roleStr = (data['role'] as String?)?.toLowerCase() ?? 'dentist';
  final role = Role.values.firstWhere(
    (r) => r.name == roleStr,
    orElse: () => Role.dentist,
  );

  // Optional profile fields
  final double? lat = (data['lat'] as num?)?.toDouble();
  final double? lng = (data['lng'] as num?)?.toDouble();

  final appUser = AppUser(
    id: uid,
    name: (data['name'] as String?) ?? name ?? (email ?? 'User'),
    email: (data['email'] as String?) ?? (email ?? ''),
    role: role,
    location: (lat != null && lng != null)
        ? LatLng(lat, lng)
        : const LatLng(41.0082, 28.9784), // Istanbul fallback
    rating: (data['rating'] is num)
        ? (data['rating'] as num).toDouble()
        : null,
    about: data['about'] as String?,
  );

  ref.read(currentUserProvider.notifier).state = appUser;
  debugPrint('✅ currentUser set: role=${appUser.role.name} email=${appUser.email}');
}

// Converts role string into your enum
Role _parseRole(String? s) {
  switch ((s ?? '').toLowerCase()) {
    case 'lab':
    case 'laboratory':
      return Role.lab;
    case 'supplier':
      return Role.supplier;
    case 'dentist':
    default:
      return Role.dentist;
  }
}

/// Live list of laboratories from Firestore
final labsStreamProvider = StreamProvider<List<AppUser>>((ref) {
  final q = FirebaseFirestore.instance
      .collection('users')
      .where('role', whereIn: ['lab', 'laboratory']);
  return q.snapshots().map((snap) {
    return snap.docs.map((d) {
      final data = d.data();
      final role = _parseRole(data['role'] as String?);
      final double? lat = (data['lat'] as num?)?.toDouble();
      final double? lng = (data['lng'] as num?)?.toDouble();
      return AppUser(
        id: d.id,
        name: (data['name'] as String?) ?? (data['email'] as String?) ?? 'User',
        email: (data['email'] as String?) ?? '',
        role: role,
        location: (lat != null && lng != null)
            ? LatLng(lat, lng)
            : const LatLng(41.0082, 28.9784),
        rating: (data['rating'] is num) ? (data['rating'] as num).toDouble() : null,
        about: data['about'] as String?,
      );
    }).toList();
  });
});