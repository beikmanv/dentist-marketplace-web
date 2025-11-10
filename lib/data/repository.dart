// lib/data/repository.dart
import 'models.dart';

/// Common repo contract so we can swap MockRepo ↔ FirestoreRepo without UI changes.
abstract class Repository {
  // ----- Read API -----
  List<AppUser> get users; // ← NEW
  List<RequestItem> get requests;
  List<Bid> bidsFor(String requestId);
  List<ChatMessage> chatFor(String requestId);
  LabCaseStage labCaseStageOf(String requestId);
  String? getUserNameById(String userId);

  // Role-aware feeds
  List<RequestItem> supplierRfqFeed({required String supplierId});
  List<RequestItem> supplierOrders({required String supplierId});
  List<RequestItem> labInbox({required String labId});
  List<RequestItem> labCases({required String labId});
  Map<RequestStatus, List<RequestItem>> casesByStatus({
    required AppUser user,
    List<RequestStatus>? filters,
  });

  // ----- Mutations -----
  String createMaterialsRequest({
    required String dentistId,
    required List<MaterialItem> items,
    required double maxDistanceKm,
    String? note,
  });

  void addBid({
    required String requestId,
    required String supplierId,
    required double price,
    required String eta,
  });

  void acceptBid(String requestId, String supplierId);

  // --- Lab bids (laboratory offers on labwork requests)
  Future<String> submitLabBid({
    required String requestId,
    required String labId,
    required double price,
    required int etaHours,
    String? note,
  });

  Future<void> acceptLabBid({required String requestId, required String bidId});

  Future<String> createDirectLabRequest({
    required String dentistId,
    required String labId,
    required double maxDistanceKm,
    String? note,
    int? pickupEtaHours,
  });

  void acceptLabRequest(String requestId);
  void acceptLabRequestBy({required String requestId, required String labId});
  void updateLabCaseStage(String requestId, LabCaseStage stage);
  void completeRequest(String requestId);
  void deleteRequest(String requestId);
  void declineLabRequest(String requestId);

  // Optional helpers
  List<AppUser> labsWithin(double km);
  List<AppUser> suppliersWithin(double km);

  // Chat
  void addMessage({
    required String requestId,
    required String userId,
    required String text,
  });
}
