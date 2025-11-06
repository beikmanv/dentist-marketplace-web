import 'package:flutter/foundation.dart';

abstract class Repository {
  // ... existing method declarations ...

  // --- Lab bids (laboratory offers on labwork requests)
  Future<String> submitLabBid({
    required String requestId,
    required String labId,
    required double price,
    required int etaHours,
    String? note,
  });

  Future<void> acceptLabBid({
    required String requestId,
    required String bidId,
  });
}

class MockRepo implements Repository {
  // ... existing method implementations ...

  @override
  Future<String> submitLabBid({
    required String requestId,
    required String labId,
    required double price,
    required int etaHours,
    String? note,
  }) async {
    debugPrint('🧪 [MockRepo] submitLabBid request=$requestId lab=$labId price=$price eta=$etaHours');
    return 'mock-lab-bid-${DateTime.now().millisecondsSinceEpoch}';
  }

  @override
  Future<void> acceptLabBid({
    required String requestId,
    required String bidId,
  }) async {
    debugPrint('🧪 [MockRepo] acceptLabBid request=$requestId bid=$bidId');
  }
}