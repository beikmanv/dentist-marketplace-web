import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/models/material_item.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/data/repositories/request_item_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final requestItemRepositoryProvider = Provider<RequestItemRepository>((ref) {
  return RequestItemRepository(FirebaseFirestore.instance);
});

final requestItemById = StreamProvider.family<RequestItem?, String>(
  dependencies: [requestItemRepositoryProvider],
  (ref, id) {
    final repo = ref.watch(requestItemRepositoryProvider);
    return repo.streamRequestItemById(id);
  },
);

final requestItemsProvider = StreamProvider<List<RequestItem>>(
  dependencies: [requestItemRepositoryProvider, appUserProvider],
  (ref) {
    final repo = ref.watch(requestItemRepositoryProvider);
    final userAsync = ref.watch(appUserProvider);

    return userAsync.when(
      data: (user) {
        if (user == null) return const Stream.empty();

        return repo.streamRequestItemsForUser(user);
      },
      loading: () => const Stream.empty(),
      error: (_, __) => const Stream.empty(),
    );
  },
);

// UI-level local state for user-selected statuses
final selectedStatusesProvider = StateProvider<List<RequestStatus>?>(
  (ref) => null,
);

// UI-level local state for user-selected lab stages
final selectedLabStagesProvider = StateProvider<List<LabCaseStage>?>(
  (ref) => null,
);

final groupedRequestsProvider =
    StreamProvider<Map<RequestStatus, List<RequestItem>>>(
      dependencies: [
        requestItemRepositoryProvider,
        appUserProvider,
        selectedStatusesProvider,
      ],
      (ref) {
        final repo = ref.watch(requestItemRepositoryProvider);
        final userAsync = ref.watch(appUserProvider);
        final statuses = ref.watch(selectedStatusesProvider);

        return userAsync.when(
          data: (user) {
            if (user == null) return const Stream.empty();

            return repo.streamGroupedRequestsForUser(
              user: user,
              statuses: statuses,
            );
          },
          loading: () => const Stream.empty(),
          error: (_, __) => const Stream.empty(),
        );
      },
    );

final labStageRequestsProvider =
    StreamProvider<Map<LabCaseStage, List<RequestItem>>>(
      dependencies: [
        requestItemRepositoryProvider,
        appUserProvider,
        selectedLabStagesProvider,
      ],
      (ref) {
        final repo = ref.watch(requestItemRepositoryProvider);
        final userAsync = ref.watch(appUserProvider);
        final statuses = ref.watch(selectedLabStagesProvider);

        return userAsync.when(
          data: (user) {
            if (user == null) return const Stream.empty();

            return repo.streamLabStageRequestsForUser(
              user: user,
              statuses: statuses,
            );
          },
          loading: () => const Stream.empty(),
          error: (_, __) => const Stream.empty(),
        );
      },
    );

class RequestItemController extends AutoDisposeNotifier<void> {
  late final RequestItemRepository _repo;

  @override
  void build() {
    _repo = ref.watch(requestItemRepositoryProvider);
  }

  Future<void> updateItemStatus(
    RequestItem item,
    RequestStatus status,
    AppUser user,
  ) async {
    await _repo.updateItemStatus(item, status, user);
  }

  Future<void> updateItemLabStage(RequestItem item, LabCaseStage stage) async {
    await _repo.updateItemLabStage(item, stage);
  }

  Future<String> submitLabBid({
    required RequestItem item,
    required AppUser labUser,
    required double price,
    required int etaHours,
    String? note,
  }) async {
    return await _repo.submitLabBid(
      item: item,
      labUser: labUser,
      price: price,
      etaHours: etaHours,
    );
  }

  Future<String> requestMaterials({
    required List<MaterialItem> materials,
    required AppUser dentistUser,
    required double maxDistanceKm,
    String? note,
  }) async {
    return await _repo.requestMaterials(
      materials: materials,
      dentistUser: dentistUser,
      maxDistanceKm: maxDistanceKm,
      note: note,
    );
  }

  Future<String> requestLabwork({
    required AppUser dentistUser,
    required AppUser labUser,
    required double maxDistanceKm,
    String? note,
    int? pickupEtaHours,
  }) async {
    return await _repo.requestLabwork(dentistUser: dentistUser, labUser: labUser, maxDistanceKm: maxDistanceKm);
  }

  Future<void> deleteRequest({required RequestItem item}) async {
    return await _repo.deleteRequest(item: item);
  }
}

final requestItemControllerProvider =
    AutoDisposeNotifierProvider<RequestItemController, void>(
      RequestItemController.new,
    );
