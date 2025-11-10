import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';

class RequestItemRepository {
  final FirebaseFirestore _firestore;

  RequestItemRepository(this._firestore);

  Stream<List<RequestItem>> streamRequestItemsForUser(AppUser user) {
    final col = _firestore.collection('requests');

    late Query<Map<String, dynamic>> query;

    switch (user.role) {
      case Role.dentist:
        query = col
            .where('dentistId', isEqualTo: user.id)
            .orderBy('createdAt', descending: true);
        break;

      case Role.lab:
        query = col
            .where(
              Filter.and(
                Filter.or(
                  Filter('acceptedLabId', isEqualTo: user.id),
                  Filter('targetId', isEqualTo: user.id),
                ),
                Filter('type', isEqualTo: RequestType.labwork.name),
              ),
            )
            .orderBy('createdAt', descending: true);
        break;

      case Role.supplier:
        query = col
            .where(
              Filter.and(
                Filter.or(
                  Filter('acceptedSupplierId', isEqualTo: user.id),
                  Filter('targetId', isEqualTo: user.id),
                ),
                Filter('type', isEqualTo: RequestType.materials.name),
              ),
            )
            .orderBy('createdAt', descending: true);
        break;
    }

    return query.snapshots().map(
      (snapshot) =>
          snapshot.docs.map((doc) => RequestItem.fromJson(doc.data())).toList(),
    );
  }

  Stream<Map<RequestStatus, List<RequestItem>>> streamGroupedRequestsForUser({
    required AppUser user,
    List<RequestStatus>? statuses,
  }) {
    final effectiveStatuses = statuses ?? RequestStatus.values;

    return streamRequestItemsForUser(user).map((requests) {
      final Map<RequestStatus, List<RequestItem>> grouped = {
        for (var status in effectiveStatuses) status: [],
      };
      final Map<String, RequestItem> added = {};

      for (final r in requests) {
        // Same role filtering logic (for redundancy/safety)
        if (user.role == Role.dentist && r.dentistId != user.id) continue;
        if (user.role == Role.lab &&
            !([r.targetId, r.acceptedLabId].contains(user.id) &&
                r.type == RequestType.labwork)) {
          continue;
        }
        if (user.role == Role.supplier &&
            !([r.targetId, r.acceptedSupplierId].contains(user.id) &&
                r.type == RequestType.materials)) {
          continue;
        }

        if (added[r.id] != null || grouped[r.status] == null) continue;

        grouped[r.status]!.add(r);
        added[r.id] = r;
      }

      // Sort each group by createdAt descending
      for (final k in grouped.keys) {
        grouped[k]!.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      }

      return grouped;
    });
  }

  Future<void> updateItemStatus(
    RequestItem item,
    RequestStatus status,
    AppUser user,
  ) async {
    if (status == RequestStatus.accepted) {
      switch (item.type) {
        case RequestType.labwork:
          await _firestore.collection('requests').doc(item.id).update({
            'status': status.name,
            'acceptedLabId': user.id,
          });
        case RequestType.materials:
          await _firestore.collection('requests').doc(item.id).update({
            'status': status.name,
            'acceptedLabId': user.id,
          });
      }

      return;
    }

    await _firestore.collection('requests').doc(item.id).update({
      'status': status.name,
    });
  }
}
