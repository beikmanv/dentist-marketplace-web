import 'package:dental_marketplace_models/models/bid.dart';
import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/repositories/bid_repository.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bid_providers.g.dart';

@riverpod
BidRepository bidRepository(Ref ref) => BidRepository();

@Riverpod(dependencies: [bidRepository])
Stream<Bid?> bidById(Ref ref, String id, String requestId) {
  final repo = ref.watch(bidRepositoryProvider);
  return repo.streamBidById(id, requestId);
}

@Riverpod(dependencies: [bidRepository])
Stream<List<Bid>?> bidForMaterialsRequest(Ref ref, String requestId) {
  final repo = ref.watch(bidRepositoryProvider);
  return repo.streamBidsForRequest(requestId);
}

@riverpod
class BidController extends _$BidController {
  late final BidRepository _repo;

  @override
  void build() {
    _repo = ref.watch(bidRepositoryProvider);
  }

  Future<String> submitBid({
    required String senderId,
    required String requestId,
    required int subunitPrice,
    required String currency,
    String? note,
    int? pickupEtaHours,
  }) async => await _repo.submitBid(
    senderId: senderId,
    requestId: requestId,
    subunitPrice: subunitPrice,
    currency: currency.toLowerCase(),
    note: note,
    pickupEtaHours: pickupEtaHours,
  );

  Future<void> deleteBid(String id, String requestId) async =>
      await _repo.deleteBid(id, requestId);

  Future<void> updateBid({
    required String id,
    required BidStatus status,
    required String requestId,
    String? senderId,
  }) async => await _repo.updateBid(
    id: id,
    status: status,
    senderId: senderId,
    requestId: requestId,
  );
}
