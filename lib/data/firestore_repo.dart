import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'repository.dart';
import 'models.dart';
import 'firestore/users_store.dart';
import 'firestore/requests_store.dart';
import 'firestore/bids_store.dart';
import 'firestore/chats_store.dart';
import 'package:flutter/foundation.dart';

class FirestoreRepo implements Repository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  late final UsersStore _users;
  late final RequestsStore _requests;
  late final BidsStore _bids;
  late final ChatsStore _chats;

  FirestoreRepo() {
    _users = UsersStore(_db);
    _requests = RequestsStore(_db);
    _bids = BidsStore(_db);
    _chats = ChatsStore(_db);
  }

  // ---- Reads ----
  @override List<AppUser> get users => _users.users;
  @override List<RequestItem> get requests => _requests.requests;
  @override List<Bid> bidsFor(String requestId) => _bids.bidsFor(requestId);
  @override List<ChatMessage> chatFor(String requestId) => _chats.chatFor(requestId);
  @override LabCaseStage labCaseStageOf(String requestId) => _requests.labCaseStageOf(requestId);

  // Role-aware feeds (computed from requests)
  @override List<RequestItem> supplierRfqFeed({required String supplierId}) =>
      requests.where((r) =>
      r.type == RequestType.materials &&
          r.status == RequestStatus.requested &&
          r.acceptedSupplierId == null).toList();

  @override List<RequestItem> supplierOrders({required String supplierId}) =>
      (requests.where((r) =>
      r.type == RequestType.materials &&
          r.acceptedSupplierId == supplierId &&
          r.status != RequestStatus.completed).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt)));

  @override List<RequestItem> labInbox({required String labId}) =>
      (requests.where((r) =>
      r.type == RequestType.labwork &&
          r.targetId == labId &&
          r.status == RequestStatus.requested).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt)));

  @override List<RequestItem> labCases({required String labId}) =>
      (requests.where((r) =>
      r.type == RequestType.labwork &&
          (r.targetId == labId || r.acceptedSupplierId == labId) &&
          r.status != RequestStatus.completed).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt)));

  // ---- Writes (delegate) ----
  @override String createMaterialsRequest({
    required String dentistId,
    required List<MaterialItem> items,
    required double maxDistanceKm,
    String? note,
  }) {
    // Fire-and-forget id; caller doesn't need await in current UI
    _requests.createMaterialsRequest(
      dentistId: dentistId,
      items: items,
      maxDistanceKm: maxDistanceKm,
      note: note,
    );
    // Return a temporary id (not used) — or change your UI to await Future<String>
    return 'pending';
  }

  @override void addBid({
    required String requestId,
    required String supplierId,
    required double price,
    required String eta,
  }) {
    _bids.addBid(
      requestId: requestId,
      supplierId: supplierId,
      price: price,
      eta: eta,
    );
  }

  @override void acceptBid(String requestId, String supplierId) =>
      _requests.acceptBid(requestId, supplierId);

  @override
  Future<String> createDirectLabRequest({
    required String dentistId,
    required String labId,
    required double maxDistanceKm,
    String? note,
    int? pickupEtaHours,
  }) async {
    final id = _db.collection('requests').doc().id;
    debugPrint('📝 createDirectLabRequest(id=$id, dentist=$dentistId → lab=$labId)');

    try {
      final now = DateTime.now();
      final doc = _db.collection('requests').doc(id);
      final payload = {
        'id': id,
        'type': 'labwork',
        'dentistId': dentistId,
        'targetId': labId,
        'acceptedSupplierId': null,
        'status': 'requested',
        'items': const [],
        'maxDistanceKm': maxDistanceKm,
        'createdAt': now.toIso8601String(),
        'note': note,
        'pickupEtaHours': pickupEtaHours,
      };
      await doc.set(payload).timeout(const Duration(seconds: 10));
      debugPrint('🟢 [FirestoreRepo] created request docId=$id');
      return id;
    } on TimeoutException {
      debugPrint('⏳ [FirestoreRepo] createDirectLabRequest TIMEOUT (id=$id)');
      return id; // Return id even on timeout so app doesn’t crash
    } catch (e, st) {
      debugPrint('🔴 [FirestoreRepo] createDirectLabRequest error: $e\n$st');
      return id; // Return id to avoid null
    }
  }

  @override void acceptLabRequest(String requestId) =>
      _requests.acceptLabRequestBy(requestId: requestId, labId: '');

  @override void acceptLabRequestBy({required String requestId, required String labId}) =>
      _requests.acceptLabRequestBy(requestId: requestId, labId: labId);

  @override void updateLabCaseStage(String requestId, LabCaseStage stage) =>
      _requests.updateLabCaseStage(requestId, stage);

  @override void completeRequest(String requestId) =>
      _requests.completeRequest(requestId);

  @override
  void deleteRequest(String requestId) {
    _requests.deleteRequest(requestId);
  }

  @override void declineLabRequest(String requestId) =>
      _requests.deleteRequest(requestId);

  @override void addMessage({
    required String requestId,
    required String userId,
    required String text,
  }) => _chats.addMessage(requestId: requestId, userId: userId, text: text);

  // Extra:
  @override List<AppUser> labsWithin(double km) =>
      users.where((u) => u.role == Role.lab).toList();

  @override List<AppUser> suppliersWithin(double km) =>
      users.where((u) => u.role == Role.supplier).toList();
}