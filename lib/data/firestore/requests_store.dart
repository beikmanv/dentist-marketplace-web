import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models.dart';

class RequestsStore {
  final FirebaseFirestore db;
  RequestsStore(this.db) { _attach(); }

  final List<RequestItem> _requests = [];
  final Map<String, LabCaseStage> _labStages = {};
  StreamSubscription? _sub;

  List<RequestItem> get requests => List.unmodifiable(_requests);
  LabCaseStage labCaseStageOf(String requestId) =>
      _labStages[requestId] ?? LabCaseStage.pickup;

  // ---- listeners ----
  void _attach() {
    _sub?.cancel();
    _sub = db.collection('requests')
        .orderBy('createdAt', descending: true)
        .limit(500)
        .snapshots()
        .listen((snap) {
      _requests
        ..clear()
        ..addAll(snap.docs.map(_fromDoc));
    });
  }

  RequestItem _fromDoc(DocumentSnapshot d) {
    final data = (d.data() as Map<String, dynamic>?) ?? {};
    final status = _statusFrom((data['status'] as String?) ?? 'requested');
    final type   = ((data['type'] as String?) ?? 'materials') == 'labwork'
        ? RequestType.labwork : RequestType.materials;
    final items  = ((data['items'] as List?) ?? const [])
        .map((e) => MaterialItem((e['id'] ?? '') as String, (e['name'] ?? 'Item') as String))
        .toList();
    final createdAt = (data['createdAt'] is Timestamp)
        ? (data['createdAt'] as Timestamp).toDate()
        : DateTime.now();

    _labStages[d.id] = _stageFrom(data['labStage'] as String?);

    return RequestItem(
      id: d.id,
      type: type,
      dentistId: (data['dentistId'] as String?) ?? '',
      targetId: data['targetId'] as String?,
      acceptedSupplierId: data['acceptedSupplierId'] as String?,
      status: status,
      items: items,
      maxDistanceKm: (data['maxDistanceKm'] is num)
          ? (data['maxDistanceKm'] as num).toDouble() : 0.0,
      createdAt: createdAt,
      note: data['note'] as String?,
    );
  }

  // ---- writes ----
  Future<String> createMaterialsRequest({
    required String dentistId,
    required List<MaterialItem> items,
    required double maxDistanceKm,
    String? note,
  }) async {
    final doc = db.collection('requests').doc();
    await doc.set({
      'type': 'materials',
      'dentistId': dentistId,
      'targetId': null,
      'acceptedSupplierId': null,
      'status': 'requested',
      'items': items.map((e) => {'id': e.id, 'name': e.name}).toList(),
      'maxDistanceKm': maxDistanceKm,
      'createdAt': FieldValue.serverTimestamp(),
      'note': note,
    });
    return doc.id;
  }

  Future<String> createDirectLabRequest({
    required String dentistId,
    required String labId,
    required double maxDistanceKm,
    String? note,
    int? pickupEtaHours,
  }) async {
    final doc = db.collection('requests').doc();
    await doc.set({
      'type': 'labwork',
      'dentistId': dentistId,
      'targetId': labId,
      'acceptedSupplierId': null,
      'status': 'requested',
      'items': const [],
      'maxDistanceKm': maxDistanceKm,
      'createdAt': FieldValue.serverTimestamp(),
      'note': note,
      'labStage': 'pickup',
      'pickupEtaHours': pickupEtaHours,
    });
    return doc.id;
  }

  Future<void> acceptBid(String requestId, String supplierId) async {
    await db.collection('requests').doc(requestId).update({
      'acceptedSupplierId': supplierId,
      'status': 'accepted',
    });
  }

  Future<void> acceptLabRequestBy({required String requestId, required String labId}) async {
    await db.collection('requests').doc(requestId).update({
      'acceptedSupplierId': labId,
      'status': 'accepted',
      'labStage': 'pickup',
    });
  }

  Future<void> updateLabCaseStage(String requestId, LabCaseStage stage) async {
    await db.collection('requests').doc(requestId).update({
      'labStage': _stageTo(stage),
      'status': _statusTo(_statusForStage(stage)),
    });
  }

  Future<void> completeRequest(String requestId) async {
    await db.collection('requests').doc(requestId).update({'status': 'completed'});
  }

  Future<void> declineLabRequest(String requestId) async {
    await db.collection('requests').doc(requestId).update({'status': 'cancelled'});
  }
  

  Future<void> deleteRequest(String requestId) async {
    await db.collection('requests').doc(requestId).delete();
  }

  // ---- helpers ----
  RequestStatus _statusForStage(LabCaseStage s) {
    switch (s) {
      case LabCaseStage.pickup:    return RequestStatus.accepted;
      case LabCaseStage.inDesign:  return RequestStatus.inProgress;
      case LabCaseStage.ready:     return RequestStatus.ready;
      case LabCaseStage.delivered: return RequestStatus.delivered;
    }
  }

  String _statusTo(RequestStatus s) {
    switch (s) {
      case RequestStatus.requested:  return 'requested';
      case RequestStatus.accepted:   return 'accepted';
      case RequestStatus.inProgress: return 'inProgress';
      case RequestStatus.ready:      return 'ready';
      case RequestStatus.delivered:  return 'delivered';
      case RequestStatus.completed:  return 'completed';
      case RequestStatus.cancelled:  return 'cancelled';
    }
  }

  RequestStatus _statusFrom(String s) {
    switch (s) {
      case 'accepted':   return RequestStatus.accepted;
      case 'inProgress': return RequestStatus.inProgress;
      case 'ready':      return RequestStatus.ready;
      case 'delivered':  return RequestStatus.delivered;
      case 'completed':  return RequestStatus.completed;
      case 'cancelled':  return RequestStatus.cancelled;
      default:           return RequestStatus.requested;
    }
  }

  String _stageTo(LabCaseStage s) {
    switch (s) {
      case LabCaseStage.pickup:    return 'pickup';
      case LabCaseStage.inDesign:  return 'inDesign';
      case LabCaseStage.ready:     return 'ready';
      case LabCaseStage.delivered: return 'delivered';
    }
  }

  LabCaseStage _stageFrom(String? s) {
    switch (s) {
      case 'inDesign':  return LabCaseStage.inDesign;
      case 'ready':     return LabCaseStage.ready;
      case 'delivered': return LabCaseStage.delivered;
      default:          return LabCaseStage.pickup;
    }
  }

  void dispose() => _sub?.cancel();
}