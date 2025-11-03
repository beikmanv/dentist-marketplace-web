import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models.dart';

class ChatsStore {
  final FirebaseFirestore db;
  ChatsStore(this.db) { _attach(); }

  final List<ChatMessage> _messages = [];
  StreamSubscription? _sub;

  List<ChatMessage> chatFor(String requestId) =>
      (_messages.where((m) => m.requestId == requestId).toList()
        ..sort((a, b) => a.sentAt.compareTo(b.sentAt)));

  void _attach() {
    _sub?.cancel();
    _sub = db.collection('chats')
        .orderBy('sentAt')
        .limit(5000)
        .snapshots()
        .listen((snap) {
      _messages
        ..clear()
        ..addAll(snap.docs.map((d) {
          final data = d.data() as Map<String, dynamic>? ?? {};
          final sentAt = (data['sentAt'] is Timestamp)
              ? (data['sentAt'] as Timestamp).toDate()
              : DateTime.now();
          return ChatMessage(
            id: d.id,
            requestId: (data['requestId'] as String?) ?? '',
            userId: (data['userId'] as String?) ?? '',
            text: (data['text'] as String?) ?? '',
            sentAt: sentAt,
          );
        }));
    });
  }

  Future<void> addMessage({
    required String requestId,
    required String userId,
    required String text,
  }) async {
    await db.collection('chats').doc().set({
      'requestId': requestId,
      'userId': userId,
      'text': text,
      'sentAt': FieldValue.serverTimestamp(),
    });
  }

  void dispose() => _sub?.cancel();
}