import 'dart:typed_data';

import 'package:flutter/material.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:cloud_firestore/cloud_firestore.dart';

import '../data/models.dart';
import '../data/mock_repo.dart' hide LabCaseStage; // use enum from models.dart only

// -----------------------------------------------------------------------------
// Mock repo (in-memory demo data) — still used for Week 2 flows
// -----------------------------------------------------------------------------
final repoProvider = Provider<MockRepo>((ref) => MockRepo());

// Optional UI state
final heroImageProvider = StateProvider<String?>((ref) => null);
final heroImageBytesProvider = StateProvider<Uint8List?>((ref) => null);

// -----------------------------------------------------------------------------
// Firebase Auth / Firestore user wiring
// -----------------------------------------------------------------------------

// Emits the Firebase user (or null) whenever auth state changes.
final authStateProvider = StreamProvider<fb.User?>(
      (ref) => fb.FirebaseAuth.instance.authStateChanges(),
);

// Stream the Firestore /users/{uid} document for a specific uid
final userDocProvider = StreamProvider.family<
    DocumentSnapshot<Map<String, dynamic>>?, String>((ref, uid) {
  return FirebaseFirestore.instance
      .collection('users')
      .doc(uid)
      .snapshots();
});

// Current signed-in AppUser mapped from Firestore.
// IMPORTANT: returns null immediately when signed out.
final currentUserProvider = Provider<AppUser?>((ref) {
  final auth = ref.watch(authStateProvider).value; // Firebase user
  if (auth == null) return null; // 🔴 Signed out → null instantly

  final snap = ref.watch(userDocProvider(auth.uid)).value;
  if (snap == null || !snap.exists) return null;

  final data = snap.data()!;
  final roleStr = (data['role'] as String?) ?? 'dentist';
  final Role role = switch (roleStr) {
    'lab' => Role.lab,
    'supplier' => Role.supplier,
    _ => Role.dentist,
  };

  final double rating =
  (data['rating'] is num) ? (data['rating'] as num).toDouble() : 0.0;
  final String? about = data['about'] as String?;

  LatLng location = const LatLng(0, 0);
  final loc = data['location'];
  if (loc is GeoPoint) location = LatLng(loc.latitude, loc.longitude);

  return AppUser(
    id: snap.id,
    name: (data['name'] as String?) ?? '—',
    role: role,
    rating: rating,
    about: about,
    location: location,
  );
});

/// Convenience: current user id (or null)
final currentUserIdProvider = Provider<String?>(
  (ref) => ref.watch(currentUserProvider)?.id,
);

// -----------------------------------------------------------------------------
// Requests / Bids / Chat (still from MockRepo for MVP)
// -----------------------------------------------------------------------------

/// All requests (materials + labwork)
/// Note: derived from repo; invalidate this provider after mutations
final requestsProvider = Provider<List<RequestItem>>(
  (ref) => ref.read(repoProvider).requests,
);

/// Bids & Chat (materials flow)
final bidsForProvider = Provider.family<List<Bid>, String>(
  (ref, requestId) => ref.read(repoProvider).bidsFor(requestId),
);

final chatForProvider = Provider.family<List<ChatMessage>, String>(
  (ref, requestId) => ref.read(repoProvider).chatFor(requestId),
);

/// Labs list (users with role == laboratory) — from mock users for now
final labsProvider = Provider<List<AppUser>>(
  (ref) => ref.read(repoProvider).users.where((u) => u.role == Role.lab).toList(),
);

/// Lab by ID
final labByIdProvider = Provider.family<AppUser, String>((ref, id) {
  return ref
      .read(repoProvider)
      .users
      .firstWhere((u) => u.id == id && u.role == Role.lab);
});

/// Dentist → labwork requests only
final labRequestsForDentistProvider =
    Provider.family<List<RequestItem>, String>((ref, dentistId) {
  return ref
      .read(repoProvider)
      .requests
      .where((r) => r.type == RequestType.labwork && r.dentistId == dentistId)
      .toList();
});

/// LAB: all labwork requests targeting this lab (requested or accepted)
final labInboxProvider =
    Provider.family<List<RequestItem>, String>((ref, labId) {
  final repo = ref.read(repoProvider);
  return repo.requests
      .where((r) =>
          r.type == RequestType.labwork &&
          (r.targetId == labId || r.acceptedSupplierId == labId))
      .toList();
});

/// LAB: stage for a given request (Pickup → InDesign → Ready → Delivered)
/// Derived from repo; call `ref.invalidate(labCaseStageProvider(requestId))` after updates
final labCaseStageProvider =
    Provider.family<LabCaseStage, String>((ref, requestId) {
  final repo = ref.read(repoProvider);
  return repo.labCaseStageOf(requestId);
});

// Current UI locale (kept in sync by app_actions)
final localeProvider = StateProvider<Locale>((ref) => const Locale('en'));