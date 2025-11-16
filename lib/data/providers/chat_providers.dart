// lib/data/providers/chat_providers.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dental_marketplace_mvp/data/models/chat_message.dart';
import 'package:dental_marketplace_mvp/data/repositories/chat_repository.dart';

/// Low-level repo
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  final db = FirebaseFirestore.instance;
  final auth = FirebaseAuth.instance;
  return ChatRepository(db, auth);
});

/// Live list of messages for a request
final chatMessagesProvider =
StreamProvider.family<List<ChatMessage>, String>((ref, requestId) {
  final repo = ref.watch(chatRepositoryProvider);
  return repo.listenMessages(requestId); // ✅ matches ChatRepository
});

/// Simple controller to send messages
class ChatController extends AutoDisposeNotifier<void> {
  late final ChatRepository _repo;

  @override
  void build() {
    _repo = ref.watch(chatRepositoryProvider);
  }

  Future<void> send({
    required String requestId,
    required String text,
  }) async {
    // Repo already knows the current Firebase user, so we don't pass userId here.
    await _repo.sendMessage(
      requestId: requestId,
      text: text,
    );
  }
}

final chatControllerProvider =
AutoDisposeNotifierProvider<ChatController, void>(ChatController.new);