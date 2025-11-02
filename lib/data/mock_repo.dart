// lib/data/mock_repo.dart
import 'package:uuid/uuid.dart';
import 'package:latlong2/latlong.dart';
import 'models.dart';
import 'materials_loader.dart';

class MockRepo {
  // Maps a lab case stage to a high-level RequestStatus (for dentist timeline)
  RequestStatus _statusForStage(LabCaseStage s) {
    switch (s) {
      case LabCaseStage.pickup:
        return RequestStatus.accepted;   // accepted and awaiting pickup
      case LabCaseStage.inDesign:
        return RequestStatus.inProgress;
      case LabCaseStage.ready:
        return RequestStatus.ready;
      case LabCaseStage.delivered:
        return RequestStatus.delivered;
    }
  }
  // ---------------- Core state ----------------
  final _uuid = const Uuid();
  final Map<String, LabCaseStage> _labStages = {};

  /// Labs’ services and portfolio (keyed by laboratory user id)
  final Map<String, List<LabService>> labServices = {
    'u3': const [
      LabService(id: 's1', name: 'Zirconium Crown', price: 180),
      LabService(id: 's2', name: 'Porcelain Veneer', price: 350),
    ],
    'u5': const [
      LabService(id: 's1', name: 'Zirconium Crown', price: 170),
      LabService(id: 's3', name: 'E-max Crown', price: 420),
    ],
  };

  final Map<String, List<PortfolioCase>> labPortfolio = {
    'u3': const [
      PortfolioCase(
        id: 'p1',
        title: 'Anterior zirconium',
        photos: ['https://picsum.photos/seed/lab1/640/360'],
      ),
      PortfolioCase(
        id: 'p2',
        title: 'Porcelain veneer case',
        photos: ['https://picsum.photos/seed/lab2/640/360'],
      ),
    ],
    'u5': const [
      PortfolioCase(
        id: 'p1',
        title: 'E-max single unit',
        photos: ['https://picsum.photos/seed/lab3/640/360'],
      ),
    ],
  };

  /// Users (dentist, suppliers, labs)
  final List<AppUser> users = [
    const AppUser(
      id: 'u1',
      name: 'Dr. Ada Tooth',
      role: Role.dentist,
      location: LatLng(41.0082, 28.9784), // Istanbul
    ),
    const AppUser(
      id: 'u2',
      name: 'Smile Supplies Ltd',
      role: Role.supplier,
      location: LatLng(41.02, 28.95),
      rating: 4.6,
      about: 'Rapid delivery of everyday consumables.',
    ),
    const AppUser(
      id: 'u3',
      name: 'Precision Lab',
      role: Role.lab,
      location: LatLng(41.01, 28.99),
      rating: 4.8,
      about: 'Zirconium and porcelain specialists since 2009.',
    ),
    const AppUser(
      id: 'u4',
      name: 'FastDent Supplier',
      role: Role.supplier,
      location: LatLng(41.03, 28.97),
      rating: 4.2,
      about: 'Competitive pricing, Istanbul-wide.',
    ),
    const AppUser(
      id: 'u5',
      name: 'Anka Lab',
      role: Role.lab,
      location: LatLng(41.04, 28.93),
      rating: 4.5,
      about: 'Aesthetic porcelain with fast turnaround.',
    ),
  ];

  // Collections
  final List<RequestItem> _requests = [];
  final List<Bid> _bids = [];
  final List<ChatMessage> _messages = [];

  // Read APIs
  List<RequestItem> get requests => List.unmodifiable(_requests);
  List<Bid> bidsFor(String requestId) =>
      _bids.where((b) => b.requestId == requestId).toList();
  List<ChatMessage> chatFor(String requestId) =>
      (_messages.where((m) => m.requestId == requestId).toList()
        ..sort((a, b) => a.sentAt.compareTo(b.sentAt)));

  MockRepo() {
    _seedDemoData();
  }

  // ---------------- Materials flow (Dentist ↔ Suppliers) ----------------

  /// Dentist creates a materials RFQ. Suppliers will bid on it.
  String createMaterialsRequest({
    required String dentistId,
    required List<MaterialItem> items,
    required double maxDistanceKm,
    String? note,
  }) {
    final id = _uuid.v4();
    _requests.add(RequestItem(
      id: id,
      type: RequestType.materials,
      dentistId: dentistId,
      status: RequestStatus.requested, // waiting for supplier offers
      items: items,
      maxDistanceKm: maxDistanceKm,
      createdAt: DateTime.now(),
      note: note,
    ));
    return id;
  }

  /// Supplier submits an offer for a materials request.
  void addBid({
    required String requestId,
    required String supplierId,
    required double price,
    required String eta,
  }) {
    final req = _requests.firstWhere(
      (r) => r.id == requestId,
      orElse: () => throw ArgumentError('Request not found'),
    );

    // Guard: only suppliers can bid on MATERIALS requests that are still open/requested.
    if (req.type != RequestType.materials) {
      throw StateError('Cannot bid on non-materials requests');
    }
    if (req.status != RequestStatus.requested) {
      throw StateError('Request is not open for bids');
    }

    _bids.add(Bid(
      id: _uuid.v4(),
      requestId: requestId,
      supplierId: supplierId,
      price: price,
      eta: eta,
      createdAt: DateTime.now(),
    ));
  }

  /// Dentist accepts one supplier’s offer for the RFQ.
  void acceptBid(String requestId, String supplierId) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;

    final req = _requests[idx];
    // Guard: only MATERIALS flow can accept a supplier; labwork must not come here.
    if (req.type != RequestType.materials) {
      throw StateError('acceptBid is only valid for materials requests');
    }
    if (req.status != RequestStatus.requested) {
      throw StateError('Request is not open for acceptance');
    }

    _requests[idx] = req.copyWith(
      acceptedSupplierId: supplierId,
      status: RequestStatus.accepted,
    );
  }

  // ---------------- Lab flow (Dentist selects Lab directly) ----------------

  /// Dentist selects a specific laboratory; request starts as "requested".
  /// The laboratory can later accept (see `acceptLabRequest`).
  String createDirectLabRequest({
    required String dentistId,
    required String labId,
    required double maxDistanceKm,
    String? note,
    int? pickupEtaHours, // optional: planned pickup ETA in hours (stored later if needed)
  }) {
    final id = _uuid.v4();
    _requests.add(RequestItem(
      id: id,
      type: RequestType.labwork,
      dentistId: dentistId,
      targetId: labId,                 // chosen laboratory
      acceptedSupplierId: null,        // not accepted yet
      status: RequestStatus.requested, // laboratory will accept/decline
      items: const [],
      maxDistanceKm: maxDistanceKm,
      createdAt: DateTime.now(),
      note: note,
    ));
    return id;
  }

  /// Back-compat: accepts the lab request by its targeted lab.
  /// Use [acceptLabRequestBy] when you have the current lab id explicitly.
  void acceptLabRequest(String requestId) {
    final i = _requests.indexWhere(
      (r) => r.id == requestId && r.type == RequestType.labwork,
    );
    if (i == -1) return;

    final labId = _requests[i].targetId;
    if (labId == null) {
      throw StateError('Lab request has no target lab');
    }

    // Initialize lab case stage as "pickup" and set high-level status to accepted.
    _labStages[requestId] = LabCaseStage.pickup;
    _requests[i] = _requests[i].copyWith(
      acceptedSupplierId: labId,
      status: _statusForStage(LabCaseStage.pickup),
    );
  }

  /// Explicit accept with guard: only the targeted lab can accept.
  void acceptLabRequestBy({required String requestId, required String labId}) {
    final i = _requests.indexWhere(
      (r) => r.id == requestId && r.type == RequestType.labwork,
    );
    if (i == -1) throw ArgumentError('Lab request not found');

    final req = _requests[i];
    if (req.targetId != labId) {
      throw StateError('This lab is not the target for the request');
    }
    if (req.status != RequestStatus.requested) {
      throw StateError('Request is not in a state that can be accepted');
    }

    _labStages[requestId] = LabCaseStage.pickup;
    _requests[i] = req.copyWith(
      acceptedSupplierId: labId,
      status: _statusForStage(LabCaseStage.pickup),
    );
  }

  // ---------------- Common helpers ----------------

  /// Mark any request (materials or labwork) as completed.
  void completeRequest(String requestId) {
    final i = _requests.indexWhere((r) => r.id == requestId);
    if (i == -1) return;
    _requests[i] = _requests[i].copyWith(status: RequestStatus.completed);
  }

  /// Append a chat message to a request.
  void addMessage({
    required String requestId,
    required String userId,
    required String text,
  }) {
    _messages.add(ChatMessage(
      id: _uuid.v4(),
      requestId: requestId,
      userId: userId,
      text: text,
      sentAt: DateTime.now(),
    ));
  }

  /// Backward-compat alias (lets old code keep using `createRequest(...)`).
  String createRequest({
    required String dentistId,
    required RequestType type,
    List<MaterialItem> items = const [],
    String? labId,
    double maxDistanceKm = 20,
  }) {
    if (type == RequestType.materials) {
      return createMaterialsRequest(
        dentistId: dentistId,
        items: items,
        maxDistanceKm: maxDistanceKm,
      );
    } else {
      return createDirectLabRequest(
        dentistId: dentistId,
        labId: labId!,
        maxDistanceKm: maxDistanceKm,
      );
    }
  }

  // ---------------- Role-aware feeds (used by Week 2 UI) ----------------

  /// Supplier RFQ feed: only materials requests that are open (not yet accepted).
  List<RequestItem> supplierRfqFeed({required String supplierId}) {
    return _requests
        .where((r) =>
            r.type == RequestType.materials &&
            r.status == RequestStatus.requested &&
            r.acceptedSupplierId == null)
        .toList();
  }

  /// Supplier Orders (after a dentist accepts that supplier's offer).
  List<RequestItem> supplierOrders({required String supplierId}) {
    return _requests
        .where((r) =>
            r.type == RequestType.materials &&
            r.acceptedSupplierId == supplierId &&
            r.status != RequestStatus.completed)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Lab Inbox: labwork requests that target this lab and are awaiting acceptance.
  List<RequestItem> labInbox({required String labId}) {
    return _requests
        .where((r) =>
            r.type == RequestType.labwork &&
            r.targetId == labId &&
            r.status == RequestStatus.requested)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Lab Cases Board: labwork assigned to this lab and not yet completed.
  List<RequestItem> labCases({required String labId}) {
    return _requests
        .where((r) =>
            r.type == RequestType.labwork &&
            r.targetId == labId &&
            r.status != RequestStatus.completed)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  // ---------------- Demo seed ----------------
  Future<void> _seedDemoData() async {
    final dentist = users.firstWhere((u) => u.role == Role.dentist);
    final supplier = users.firstWhere((u) => u.role == Role.supplier);
    final lab = users.firstWhere((u) => u.role == Role.lab);

    // Load materials from JSON catalog → map to core MaterialItem
    final catalogList = await loadAllMaterials(locale: 'en');

    List<MaterialItem> _toCore(List<dynamic> src) {
      return src.map((e) {
        try {
          // Case A: already core MaterialItem
          if (e is MaterialItem) return e;

          // Case B: catalog model with id + localized name
          final id = (e as dynamic).id as String? ?? (e as dynamic)['id'] as String;
          final nameObj = (e as dynamic).name;
          String name;
          if (nameObj == null) {
            name = 'Item';
          } else if (nameObj is String) {
            name = nameObj;
          } else if ((nameObj as dynamic).text is String Function(String)) {
            // has .text(lang)
            name = (nameObj as dynamic).text('en');
          } else {
            // try map {en,tr}
            final en = (nameObj as dynamic).en as String?;
            name = en ?? 'Item';
          }
          return MaterialItem(id, name);
        } catch (_) {
          return MaterialItem(const Uuid().v4(), 'Item');
        }
      }).toList(growable: false);
    }

    final demoItems = _toCore(catalogList);

    if (demoItems.length < 2) {
      print('⚠️ Materials catalog is empty, cannot seed demo data.');
      return;
    }

    // 1) Materials request with one supplier bid
    final materialsId = createMaterialsRequest(
      dentistId: dentist.id,
      items: [demoItems[0], demoItems[1]], // any two demo items
      maxDistanceKm: 20,
      note: 'Demo materials seed',
    );
    addBid(
      requestId: materialsId,
      supplierId: supplier.id,
      price: 42.5,
      eta: '2h',
    );

    // 2) Lab request (dentist chooses laboratory; laboratory can accept later)
    createDirectLabRequest(
      dentistId: dentist.id,
      labId: lab.id,
      maxDistanceKm: 30,
    );
  }

  // ---------------- Optional mock filters ----------------
  List<AppUser> labsWithin(double km) =>
      users.where((u) => u.role == Role.lab).toList();

  List<AppUser> suppliersWithin(double km) =>
      users.where((u) => u.role == Role.supplier).toList();

  void deleteRequest(String id) {
    _requests.removeWhere((e) => e.id == id);
  }

  // Decline a labwork request (MVP: remove it; later you can add a 'declined' status)
  void declineLabRequest(String requestId) {
    deleteRequest(requestId);
    _labStages.remove(requestId);
  }

  /// Current stage for a lab case; defaults to `pickup` if none.
  LabCaseStage labCaseStageOf(String requestId) {
    return _labStages[requestId] ?? LabCaseStage.pickup;
  }

  /// Update the stage for a lab case.
  void updateLabCaseStage(String requestId, LabCaseStage stage) {
    _labStages[requestId] = stage;
    final i = _requests.indexWhere(
      (r) => r.id == requestId && r.type == RequestType.labwork,
    );
    if (i != -1) {
      _requests[i] = _requests[i].copyWith(status: _statusForStage(stage));
    }
  }
}
