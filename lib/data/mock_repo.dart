import 'package:uuid/uuid.dart';
import 'package:latlong2/latlong.dart';
import 'models.dart';

class MockRepo {
  final _uuid = const Uuid();

  // ---------- Users ----------
  final List<AppUser> users = [
    const AppUser(
      id: 'u1',
      name: 'Dr. Ada Tooth',
      role: Role.dentist,
      location: LatLng(41.0082, 28.9784),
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

  // ---------- Mock collections ----------
  final List<RequestItem> _requests = [];
  final List<Bid> _bids = [];
  final List<ChatMessage> _messages = [];

  List<RequestItem> get requests => List.unmodifiable(_requests);
  List<Bid> bidsFor(String requestId) =>
      _bids.where((b) => b.requestId == requestId).toList();
  List<ChatMessage> chatFor(String requestId) =>
      _messages.where((m) => m.requestId == requestId).toList();

  MockRepo() {
    _seedDemoData();
  }

  // ---------- Materials ----------
  String createMaterialsRequest({
    required String dentistId,
    required List<MaterialItem> items,
    required double maxDistanceKm,
  }) {
    final id = _uuid.v4();
    _requests.add(RequestItem(
      id: id,
      type: RequestType.materials,
      dentistId: dentistId,
      status: RequestStatus.requested,
      items: items,
      maxDistanceKm: maxDistanceKm,
      createdAt: DateTime.now(),
    ));
    return id;
  }

  void addBid({
    required String requestId,
    required String supplierId,
    required double price,
    required String eta,
  }) {
    _bids.add(Bid(
      id: _uuid.v4(),
      requestId: requestId,
      supplierId: supplierId,
      price: price,
      eta: eta,
      createdAt: DateTime.now(),
    ));
  }

  void acceptBid(String requestId, String supplierId) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    _requests[idx] = _requests[idx].copyWith(
      acceptedSupplierId: supplierId,
      status: RequestStatus.accepted,
    );
  }

  // ---------- Labwork ----------
  String createDirectLabRequest({
    required String dentistId,
    required String labId,
    required double maxDistanceKm,
  }) {
    final id = _uuid.v4();
    _requests.add(RequestItem(
      id: id,
      type: RequestType.labwork,
      dentistId: dentistId,
      targetId: labId,
      acceptedSupplierId: labId,
      status: RequestStatus.accepted, // direct accept
      items: const [],
      maxDistanceKm: maxDistanceKm,
      createdAt: DateTime.now(),
    ));
    return id;
  }

  // ---------- Chat ----------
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

  // ---------- Seed some data ----------
  void _seedDemoData() {
    final dentist = users.firstWhere((u) => u.role == Role.dentist);
    final supplier = users.firstWhere((u) => u.role == Role.supplier);
    final lab = users.firstWhere((u) => u.role == Role.lab);

    final materialReq = RequestItem(
      id: _uuid.v4(),
      type: RequestType.materials,
      dentistId: dentist.id,
      status: RequestStatus.requested,
      items: const [
        MaterialItem('m1', 'Composite Resin A2'),
        MaterialItem('m2', 'Etching Gel 37%'),
      ],
      maxDistanceKm: 20,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    );
    _requests.add(materialReq);
    addBid(
      requestId: materialReq.id,
      supplierId: supplier.id,
      price: 42.5,
      eta: '2h',
    );

    createDirectLabRequest(
      dentistId: dentist.id,
      labId: lab.id,
      maxDistanceKm: 30,
    );
  }
}
