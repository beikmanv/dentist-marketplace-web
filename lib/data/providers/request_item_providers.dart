import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/repositories/request_item_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final requestItemRepositoryProvider = Provider<RequestItemRepository>((ref) {
  return RequestItemRepository(FirebaseFirestore.instance);
});

final requestItemsProvider =
    StreamProvider.family<List<RequestItem>, AppUser>((ref, user) {
      final repo = ref.watch(requestItemRepositoryProvider);
      return repo.streamRequestItemsForUser(user);
    });

class RequestItemController extends AutoDisposeNotifier<void> {
  late final RequestItemRepository _repo;

  @override
  void build() {
    _repo = ref.watch(requestItemRepositoryProvider);
  }

  Future<void> updateItemStatus(RequestItem item, RequestStatus status, AppUser user) async {
    await _repo.updateItemStatus(item, status, user);
  }
}

final requestItemControllerProvider =
    AutoDisposeNotifierProvider<RequestItemController, void>(
      RequestItemController.new,
    );

final groupedRequestsProvider =
    StreamProvider.family<Map<RequestStatus, List<RequestItem>>, AppUser?>(
  (ref, user) {
    if (user == null) return const Stream.empty();

    final repo = ref.watch(requestItemRepositoryProvider);
    return repo.streamGroupedRequestsForUser(user: user);
  },
);

/// UI-level local state for user-selected statuses (Filter chips)
final selectedStatusesProvider =
    StateProvider<List<RequestStatus>>((ref) => []);