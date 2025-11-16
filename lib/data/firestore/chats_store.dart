// lib/data/firestore/chats_store.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/chat_message.dart'; // exports ChatMessage

/// Thin Firestore wrapper for chat messages:
///   requests/{requestId}/chats/{messageId}
class ChatsStore {
  ChatsStore(this._db) {
    if (kDebugMode) {
      final authUser = FirebaseAuth.instance.currentUser;
      debugPrint('👤 [ChatsStore] auth user at init = ${authUser?.uid}');
    }
  }

  final FirebaseFirestore _db;

  /// 🔁 Live stream of messages for a single request, sorted by time.
  Stream<List<ChatMessage>> messagesForRequest(String requestId) {
    return _db
        .collection('requests')
        .doc(requestId)
        .collection('chats')
        .orderBy('sentAt', descending: false)
        .snapshots()
        .handleError((e, st) {
          debugPrint(
            '🔴 [ChatsStore] stream error for request=$requestId: $e\n$st',
          );
        }).map((snap) {
          final list = snap.docs.map((doc) {
            final data = doc.data();

            // Safely convert sentAt, which might be a Timestamp or a String
            final rawSentAt = data['sentAt'];
            DateTime sentAt;
            if (rawSentAt is Timestamp) {
              sentAt = rawSentAt.toDate();
            } else if (rawSentAt is String) {
              sentAt = DateTime.parse(rawSentAt).toUtc();
            } else {
              // Fallback: now, if the field is missing or an unexpected type
              sentAt = DateTime.now().toUtc();
            }

            return ChatMessage(
              id: doc.id,
              requestId: (data['requestId'] as String?) ?? requestId,
              userId: (data['userId'] as String?) ?? '',
              text: (data['text'] as String?) ?? '',
              sentAt: sentAt,
            );
          }).toList()
            ..sort((a, b) => a.sentAt.compareTo(b.sentAt));

          if (kDebugMode) {
            debugPrint(
              '💬 [ChatsStore] loaded ${list.length} messages for request=$requestId',
            );
          }

          return list;
        });
  }

  /// ✉️ Writes a new message to Firestore.
  Future<void> addMessage({
    required String requestId,
    required String userId,
    required String text,
  }) async {
    final col = _db
        .collection('requests')
        .doc(requestId)
        .collection('chats');

    final doc = col.doc();

    // Local object – good for UI / fallback
    final msg = ChatMessage(
      id: doc.id,
      requestId: requestId,
      userId: userId,
      text: text,
      // Will be overridden by serverTimestamp below, but keeps type consistent
      sentAt: DateTime.now().toUtc(),
    );

    try {
      await doc.set({
        ...msg.toJson(),
        // ✅ use Firestore clock for the real value
        'sentAt': FieldValue.serverTimestamp(),
      });

      if (kDebugMode) {
        debugPrint(
          '💬 [ChatsStore] added message ${doc.id} for request=$requestId',
        );
      }
    } catch (e, st) {
      // Basic error logging for now
      debugPrint(
        '❌ [ChatsStore] failed to add message for request=$requestId: $e\n$st',
      );
      rethrow; // optional – keeps behaviour explicit for callers
    }
  }
}