import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models.dart';
import '../data/mock_repo.dart' hide LabCaseStage; // use the enum from models.dart only
import 'package:flutter/material.dart' show Locale;

/// Single source of truth for our in-memory repo
final repoProvider = Provider<MockRepo>((ref) => MockRepo());

/// Dentist home hero image (optional UI state)
final heroImageProvider = StateProvider<String?>((ref) => null);
final heroImageBytesProvider = StateProvider<Uint8List?>((ref) => null);

/// Signed-in app user (Dentist / Lab / Supplier)
final currentUserProvider = StateProvider<AppUser?>((ref) {
  // Default to the demo dentist (u1) so new requests are owned by a real user id.
  final repo = ref.read(repoProvider);
  return repo.users.firstWhere((u) => u.id == 'u1', orElse: () => repo.users.first);
});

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

/// Labs list (users with role == laboratory)
final labsProvider = Provider<List<AppUser>>(
      (ref) => ref.read(repoProvider)
      .users
      .where((u) => u.role == Role.lab)
      .toList(),
);

/// Lab by ID
final labByIdProvider = Provider.family<AppUser, String>((ref, id) {
  return ref
      .read(repoProvider)
      .users
      .firstWhere((u) => u.id == id && u.role == Role.lab);
});

/// Dentist → labwork requests only
final labRequestsForDentistProvider = Provider.family<List<RequestItem>, String>(
      (ref, dentistId) => ref
      .read(repoProvider)
      .requests
      .where((r) => r.type == RequestType.labwork && r.dentistId == dentistId)
      .toList(),
);

/// LAB: all labwork requests targeting this lab (requested or accepted)
final labInboxProvider = Provider.family<List<RequestItem>, String>((ref, labId) {
  final repo = ref.read(repoProvider);
  return repo.requests
      .where((r) => r.type == RequestType.labwork &&
      (r.targetId == labId || r.acceptedSupplierId == labId))
      .toList();
});

/// LAB: stage for a given request (Pickup → InDesign → Ready → Delivered)
/// Derived from repo; call `ref.invalidate(labCaseStageProvider(requestId))` after updates
final labCaseStageProvider = Provider.family<LabCaseStage, String>((ref, requestId) {
  final repo = ref.read(repoProvider);
  return repo.labCaseStageOf(requestId);
});

// Current UI locale (kept in sync by app_actions)
final localeProvider = StateProvider<Locale>((ref) => const Locale('en'));