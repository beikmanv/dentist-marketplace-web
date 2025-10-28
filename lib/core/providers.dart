import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_repo.dart';
import '../data/models.dart';
import 'dart:typed_data';

final repoProvider = Provider<MockRepo>((ref) => MockRepo());

final heroImageProvider = StateProvider<String?>((ref) => null);
final heroImageBytesProvider = StateProvider<Uint8List?>((ref) => null);

// Signed-in app user
final currentUserProvider = StateProvider<AppUser?>((ref) => null);

// All requests (materials + labwork)
final requestsProvider = StateProvider<List<RequestItem>>(
      (ref) => ref.read(repoProvider).requests,
);

// Bids & Chat (for materials flow)
final bidsForProvider = Provider.family<List<Bid>, String>(
      (ref, requestId) => ref.watch(repoProvider).bidsFor(requestId),
);
final chatForProvider = Provider.family<List<ChatMessage>, String>(
      (ref, requestId) => ref.watch(repoProvider).chatFor(requestId),
);

// Labs list (users with role == laboratory)
final labsProvider = Provider<List<AppUser>>(
      (ref) => ref.read(repoProvider).users.where((u) => u.role == Role.lab).toList(),
);

// Lab by ID
final labByIdProvider = Provider.family<AppUser, String>(
      (ref, id) => ref
      .read(repoProvider)
      .users
      .firstWhere((u) => u.id == id && u.role == Role.lab),
);

// Dentist’s labwork requests
final labRequestsForDentistProvider =
Provider.family<List<RequestItem>, String>(
      (ref, dentistId) => ref
      .read(repoProvider)
      .requests
      .where((r) =>
  r.type == RequestType.labwork && r.dentistId == dentistId)
      .toList(),
);
