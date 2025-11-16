// lib/data/repositories/chat_repository.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../firestore/chats_store.dart';
import '../models/chat_message.dart';

class ChatRepository {
  ChatRepository(
      FirebaseFirestore db,
      FirebaseAuth auth,
      )   : _store = ChatsStore(db),
        _auth = auth;

  final ChatsStore _store;
  final FirebaseAuth _auth;

  /// 🔁 Live stream of messages for a given request.
  Stream<List<ChatMessage>> listenMessages(String requestId) {
    return _store.messagesForRequest(requestId);
  }

  /// ✉️ Send a new message as the current signed-in user.
  Future<void> sendMessage({
    required String requestId,
    required String text,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final user = _auth.currentUser;
    if (user == null) {
      throw StateError('No signed-in user to send chat message');
    }

    await _store.addMessage(
      requestId: requestId,
      userId: user.uid,   // always Firebase UID
      text: trimmed,
    );
  }
}