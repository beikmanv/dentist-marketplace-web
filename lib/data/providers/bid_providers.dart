import 'package:dental_marketplace_mvp/data/models/bid.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/repositories/bid_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final bidRepositoryProvider = Provider<BidRepository>((ref) {
  return BidRepository(FirebaseFirestore.instance);
});

final bidsProvider =
    StreamProvider.family<List<Bid>, RequestItem>((ref, item) {
      final repo = ref.watch(bidRepositoryProvider);
      return repo.streamBidsForRequestItem(item);
    });

class BidController extends AutoDisposeNotifier<void> {
  late final BidRepository _repo;

  @override
  void build() {
    _repo = ref.watch(bidRepositoryProvider);
  }
}

final bidControllerProvider =
    AutoDisposeNotifierProvider<BidController, void>(
      BidController.new,
    );