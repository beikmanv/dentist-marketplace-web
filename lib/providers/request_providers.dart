import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/material.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_models/repositories/request_repository.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'request_providers.g.dart';

@riverpod
LabworkRequestRepository labworkRequestRepository(Ref ref) =>
    LabworkRequestRepository();

@Riverpod(dependencies: [labworkRequestRepository])
Stream<LabworkRequest?> labworkRequestById(Ref ref, String id) {
  final repo = ref.watch(labworkRequestRepositoryProvider);
  return repo.streamLabworkRequestById(id);
}

@Riverpod(dependencies: [labworkRequestRepository, currentUser])
Stream<List<LabworkRequest>?> sentLabworkRequests(Ref ref) {
  final repo = ref.watch(labworkRequestRepositoryProvider);
  final currentUserAsync = ref.watch(currentUserProvider);

  return currentUserAsync.when(
    data: (user) {
      if (user == null) return const Stream.empty();

      return repo.streamLabworkRequestsFromSender(user.id);
    },
    loading: () => const Stream.empty(),
    error: (_, _) => const Stream.empty(),
  );
}

@Riverpod(dependencies: [labworkRequestRepository, currentUser])
Stream<List<LabworkRequest>?> receivedLabworkRequests(Ref ref) {
  final repo = ref.watch(labworkRequestRepositoryProvider);
  final currentUserAsync = ref.watch(currentUserProvider);

  return currentUserAsync.when(
    data: (user) {
      if (user == null) return const Stream.empty();

      return repo.streamLabworkRequestsForRecipient(user.id);
    },
    loading: () => const Stream.empty(),
    error: (_, _) => const Stream.empty(),
  );
}

@riverpod
List<LabworkStatus> selectedLabworkStatuses(Ref ref) => LabworkStatus.values;

@Riverpod(
  dependencies: [
    labworkRequestRepository,
    currentUser,
    selectedLabworkStatuses,
  ],
)
Stream<Map<LabworkStatus, List<LabworkRequest>>> groupedLabworkRequests(
  Ref ref,
) {
  final repo = ref.watch(labworkRequestRepositoryProvider);
  final currentUserAsync = ref.watch(currentUserProvider);
  final statuses = ref.watch(selectedLabworkStatusesProvider);

  return currentUserAsync.when(
    data: (user) {
      if (user == null) return const Stream.empty();

      return repo.streamGroupedLabworkRequestsForRecipient(
        user.id,
        statuses,
      );
    },
    loading: () => const Stream.empty(),
    error: (_, _) => const Stream.empty(),
  );
}

@riverpod
class LabworkRequestController extends _$LabworkRequestController {
  late final LabworkRequestRepository _repo;

  @override
  void build() {
    _repo = ref.watch(labworkRequestRepositoryProvider);
  }

  Future<String> requestLabwork({
    required String senderId,
    required String recipientId,
    required double maxDistanceKm,
    String? note,
    int? pickupEtaHours,
  }) async => await _repo.requestLabwork(
    senderId: senderId,
    recipientId: recipientId,
    maxDistanceKm: maxDistanceKm,
    note: note,
    pickupEtaHours: pickupEtaHours,
  );

  Future<void> deleteLabworkRequest(String id) async =>
      await _repo.deleteLabworkRequest(id);

  Future<void> updateLabworkStatus({
    required String id,
    required LabworkStatus status,
  }) async => await _repo.updateLabworkStatus(id: id, status: status);
}

@riverpod
MaterialsRequestRepository materialsRequestRepository(Ref ref) =>
    MaterialsRequestRepository();

@Riverpod(dependencies: [materialsRequestRepository])
Stream<MaterialsRequest?> materialsRequestById(Ref ref, String id) {
  final repo = ref.watch(materialsRequestRepositoryProvider);
  return repo.streamMaterialsRequestById(id);
}

@Riverpod(dependencies: [materialsRequestRepository, currentUser])
Stream<List<MaterialsRequest>?> sentMaterialsRequests(Ref ref) {
  final repo = ref.watch(materialsRequestRepositoryProvider);
  final currentUserAsync = ref.watch(currentUserProvider);

  return currentUserAsync.when(
    data: (user) {
      if (user == null) return const Stream.empty();

      return repo.streamMaterialsRequestsFromSender(user.id);
    },
    loading: () => const Stream.empty(),
    error: (_, _) => const Stream.empty(),
  );
}

@Riverpod(dependencies: [materialsRequestRepository, currentUser])
Stream<List<MaterialsRequest>?> receivedMaterialsRequests(Ref ref) {
  final repo = ref.watch(materialsRequestRepositoryProvider);
  final currentUserAsync = ref.watch(currentUserProvider);

  return currentUserAsync.when(
    data: (user) {
      if (user == null) return const Stream.empty();

      return repo.streamMaterialsRequestsForRecipient(user.id);
    },
    loading: () => const Stream.empty(),
    error: (_, _) => const Stream.empty(),
  );
}

@Riverpod(dependencies: [materialsRequestRepository])
Stream<List<MaterialsRequest>?> openMaterialsRequests(Ref ref) {
  final repo = ref.watch(materialsRequestRepositoryProvider);

  return repo.streamOpenMaterialsRequests();
}

@riverpod
List<MaterialsStatus> selectedMaterialsStatuses(Ref ref) =>
    MaterialsStatus.values;

@Riverpod(
  dependencies: [
    materialsRequestRepository,
    currentUser,
    selectedMaterialsStatuses,
  ],
)
Stream<Map<MaterialsStatus, List<MaterialsRequest>>> groupedMaterialsRequests(
  Ref ref,
) {
  final repo = ref.watch(materialsRequestRepositoryProvider);
  final currentUserAsync = ref.watch(currentUserProvider);
  final statuses = ref.watch(selectedMaterialsStatusesProvider);

  return currentUserAsync.when(
    data: (user) {
      if (user == null) return const Stream.empty();

      return repo.streamGroupedMaterialsRequestsForRecipient(
        user.id,
        statuses,
      );
    },
    loading: () => const Stream.empty(),
    error: (_, _) => const Stream.empty(),
  );
}

@riverpod
class MaterialsRequestController extends _$MaterialsRequestController {
  late final MaterialsRequestRepository _repo;

  @override
  void build() {
    _repo = ref.watch(materialsRequestRepositoryProvider);
  }

  Future<String> requestMaterials({
    required String senderId,
    required double maxDistanceKm,
    required List<Material> materials,
    String? note,
    int? pickupEtaHours,
  }) async {
    final IList<Material> iMaterials = materials.lock;
    return await _repo.requestMaterials(
      senderId: senderId,
      maxDistanceKm: maxDistanceKm,
      materials: iMaterials,
      note: note,
      pickupEtaHours: pickupEtaHours,
    );
  }

  Future<void> deleteMaterialsRequest(String id) async =>
      await _repo.deleteMaterialsRequest(id);

  Future<void> updateMaterialsStatus({
    required String id,
    required MaterialsStatus status,
  }) async => await _repo.updateMaterialsStatus(id: id, status: status);
}
