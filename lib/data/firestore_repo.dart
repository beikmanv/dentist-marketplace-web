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
  @override
  List<AppUser> get users => _users.users;
  @override
  List<RequestItem> get requests => _requests.requests;
  @override
  List<Bid> bidsFor(String requestId) => _bids.bidsFor(requestId);
  @override
  List<ChatMessage> chatFor(String requestId) => _chats.chatFor(requestId);
  @override
  LabCaseStage labCaseStageOf(String requestId) =>
      _requests.labCaseStageOf(requestId);
  @override
  String? getUserNameById(String userId) => _users.users.where((user) => user.id == userId).firstOrNull?.name;


  // Role-aware feeds (computed from requests)
  @override
  List<RequestItem> supplierRfqFeed({required String supplierId}) => requests
      .where(
        (r) =>
            r.type == RequestType.materials &&
            r.status == RequestStatus.requested &&
            r.acceptedSupplierId == null,
      )
      .toList();

  @override
  List<RequestItem> supplierOrders({required String supplierId}) =>
      (requests
          .where(
            (r) =>
                r.type == RequestType.materials &&
                r.acceptedSupplierId == supplierId,
          )
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt)));

  @override
  List<RequestItem> labInbox({required String labId}) =>
      (requests
          .where(
            (r) =>
                r.type == RequestType.labwork &&
                r.targetId == labId &&
                r.status == RequestStatus.requested,
          )
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt)));

  @override
  List<RequestItem> labCases({required String labId}) =>
      (requests
          .where(
            (r) =>
                r.type == RequestType.labwork &&
                (r.targetId == labId || r.acceptedSupplierId == labId),
          )
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt)));

  @override
  Map<RequestStatus, List<RequestItem>> casesByStatus({
    required AppUser user,
    List<RequestStatus>? filters,
  }) {
    final Map<RequestStatus, List<RequestItem>> grouped = {
      for (var item in filters ?? RequestStatus.values) item: [],
    };
    final Map<String, RequestItem> added = {};

    for (var r in requests) {
      if (user.role == Role.dentist && r.dentistId != user.id) {
        continue;
      }

      if (user.role == Role.lab &&
          !([r.targetId, r.acceptedSupplierId].contains(user.id) &&
              r.type == RequestType.labwork)) {
        continue;
      }

      if (user.role == Role.supplier &&
          !([r.targetId, r.acceptedSupplierId].contains(user.id) &&
              r.type == RequestType.materials)) {
        continue;
      }

      if (added[r.id] != null || grouped[r.status] == null) {
        continue;
      }

      grouped[r.status]?.add(r);
      added[r.id] = r;
    }

    Map<RequestStatus, List<RequestItem>> sortedGroup = {
      for (var k in grouped.keys) k: grouped[k]!..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
    };

    return sortedGroup;
  }

  // ---- Writes (delegate) ----
  @override
  String createMaterialsRequest({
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

  @override
  void addBid({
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

  @override
  void acceptBid(String requestId, String supplierId) =>
      _requests.acceptBid(requestId, supplierId);

  @override
  Future<String> createDirectLabRequest({
    required String dentistId,
    required String labId,
    required double maxDistanceKm,
    String? note,
    int? pickupEtaHours,
  }) async {
    // Idempotency: reuse the same doc if a duplicate call happens within ~30s
    final bucket =
        DateTime.now().toUtc().millisecondsSinceEpoch ~/ 30000; // 30s window
    final idemKey = 'labreq:$dentistId:$labId:$bucket';

    try {
      // 1) If a recent request with the same key exists, return it
      final col = _db.collection('requests');
      final existing = await col
          .where('idemKey', isEqualTo: idemKey)
          .limit(1)
          .get();
      if (existing.docs.isNotEmpty) {
        final reuseId = existing.docs.first.id;
        debugPrint(
          '🟨 [FirestoreRepo] idemKey hit → returning existing id=$reuseId',
        );
        return reuseId;
      }

      // 2) Otherwise create a new doc
      final id = col.doc().id;
      debugPrint(
        '📝 createDirectLabRequest(id=$id, dentist=$dentistId → lab=$labId)',
      );

      final now = DateTime.now();
      final requiredBy = now.add(Duration(hours: pickupEtaHours ?? 24));
      final doc = col.doc(id);

      // FIXME: Instantiate a RequestItem for type safety
      final reqItem = RequestItem(
        id: id,
        type: RequestType.labwork,
        dentistId: dentistId,
        targetId: labId,
        acceptedSupplierId: null,
        status: RequestStatus.requested,
        items: const [],
        maxDistanceKm: maxDistanceKm,
        createdAt: now,
        note: note,
        requiredBy: requiredBy,
        idemKey: idemKey,
      );
      // FIXME: Convert to JSON for compatibility
      final payload = reqItem.toJson();
      // FIXME:

      await doc.set(payload).timeout(const Duration(seconds: 10));
      debugPrint(
        '🟢 [FirestoreRepo] created request docId=$id idemKey=$idemKey',
      );
      return id;
    } on TimeoutException {
      debugPrint(
        '⏳ [FirestoreRepo] createDirectLabRequest TIMEOUT (idemKey=$idemKey)',
      );
      // On timeout we cannot know if write succeeded; best effort: try to find it by idemKey
      try {
        final col = _db.collection('requests');
        final retry = await col
            .where('idemKey', isEqualTo: idemKey)
            .limit(1)
            .get();
        if (retry.docs.isNotEmpty) return retry.docs.first.id;
      } catch (_) {}
      // Fallback: return a synthetic id to avoid nulls
      return 'pending';
    } catch (e, st) {
      debugPrint('🔴 [FirestoreRepo] createDirectLabRequest error: $e\n$st');
      // Best effort: see if a doc was created anyway (race with slow network)
      try {
        final col = _db.collection('requests');
        final retry = await col
            .where('idemKey', isEqualTo: idemKey)
            .limit(1)
            .get();
        if (retry.docs.isNotEmpty) return retry.docs.first.id;
      } catch (_) {}
      rethrow;
    }
  }

  @override
  void acceptLabRequest(String requestId) =>
      _requests.acceptLabRequestBy(requestId: requestId, labId: '');

  @override
  void acceptLabRequestBy({required String requestId, required String labId}) =>
      _requests.acceptLabRequestBy(requestId: requestId, labId: labId);

  @override
  void updateLabCaseStage(String requestId, LabCaseStage stage) =>
      _requests.updateLabCaseStage(requestId, stage);

  @override
  void completeRequest(String requestId) =>
      _requests.completeRequest(requestId);

  @override
  void deleteRequest(String requestId) {
    _requests.deleteRequest(requestId);
  }

  @override
  void declineLabRequest(String requestId) =>
      _requests.declineLabRequest(requestId);

  @override
  void addMessage({
    required String requestId,
    required String userId,
    required String text,
  }) => _chats.addMessage(requestId: requestId, userId: userId, text: text);

  // Extra:
  @override
  List<AppUser> labsWithin(double km) =>
      users.where((u) => u.role == Role.lab).toList();

  @override
  List<AppUser> suppliersWithin(double km) =>
      users.where((u) => u.role == Role.supplier).toList();

  // --- LAB BIDS ---
  Future<String> submitLabBid({
    required String requestId,
    required String labId,
    required double price,
    required int etaHours,
    String? note,
  }) async {
    final bidsCol = _db
        .collection('requests')
        .doc(requestId)
        .collection('bids');

    // Idempotency within ~30s for same lab & request
    final bucket = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 30000;
    final idemKey = 'labbid:$requestId:$labId:$bucket';

    // Reuse recent bid if exists
    final existing = await bidsCol
        .where('idemKey', isEqualTo: idemKey)
        .limit(1)
        .get();
    if (existing.docs.isNotEmpty) {
      final id = existing.docs.first.id;
      debugPrint('🟨 [FirestoreRepo] lab bid idemKey hit → $id');
      return id;
    }

    final doc = bidsCol.doc();
    final payload = {
      'id': doc.id,
      'requestId': requestId,
      'bidderId': labId,
      'role': 'lab',
      'price': price,
      'etaHours': etaHours,
      'note': note,
      'idemKey': idemKey,
      'createdAt': FieldValue.serverTimestamp(),
    };

    await doc.set(payload);
    debugPrint(
      '🟢 [FirestoreRepo] lab bid created id=${doc.id} for request=$requestId',
    );
    return doc.id;
  }

  Future<void> acceptLabBid({
    required String requestId,
    required String bidId,
  }) async {
    final reqRef = _db.collection('requests').doc(requestId);
    final bidRef = reqRef.collection('bids').doc(bidId);

    final bidSnap = await bidRef.get();
    if (!bidSnap.exists) {
      throw Exception('Bid not found');
    }
    final bid = bidSnap.data()!;
    final price = (bid['price'] as num).toDouble();
    final labId = bid['bidderId'] as String;

    await reqRef.update({
      'acceptedLabId': labId,
      'acceptedBidId': bidId,
      'acceptedPrice': price,
      'status': 'accepted',
      'updatedAt': FieldValue.serverTimestamp(),
    });

    debugPrint(
      '✅ [FirestoreRepo] lab bid accepted bid=$bidId → request=$requestId',
    );
  }
}
