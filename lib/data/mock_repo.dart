import 'models.dart';
import 'package:latlong2/latlong.dart';
import 'package:uuid/uuid.dart';

// ====== MOCK DATA / REPOSITORY (seeded) ======
class MockRepo {
  final _uuid = Uuid();

  // Demo users
  final List<User> users = const [
    User(
      id: 'u1',
      name: 'Dr. Ada Tooth',
      role: Role.dentist,
      location: LatLng(51.5074, -0.1278), // London
    ),
    User(
      id: 'u2',
      name: 'Smile Supplies Ltd',
      role: Role.supplier,
      location: LatLng(51.515, -0.1),
    ),
    User(
      id: 'u3',
      name: 'Precision Lab',
      role: Role.lab,
      location: LatLng(51.52, -0.12),
    ),
    User(
      id: 'u4',
      name: 'FastDent Supplier',
      role: Role.supplier,
      location: LatLng(51.50, -0.09),
    ),
  ];

  // Demo catalog
  final List<MaterialItem> catalog = const [
    MaterialItem('m1', 'Composite Resin A2'),
    MaterialItem('m2', 'Alginate Powder'),
    MaterialItem('m3', 'Impression Trays'),
    MaterialItem('m4', 'Zirconia Block 98mm'),
    MaterialItem('m5', 'Etching Gel 37%'),
  ];

  final List<RequestItem> _requests = [];
  final List<Bid> _bids = [];
  final List<ChatMessage> _messages = [];

  List<RequestItem> get requests => List.unmodifiable(_requests);
  List<Bid> bidsFor(String requestId) =>
      _bids.where((b) => b.requestId == requestId).toList();
  List<ChatMessage> chatFor(String requestId) =>
      (_messages.where((m) => m.requestId == requestId).toList()
        ..sort((a, b) => a.sentAt.compareTo(b.sentAt)));

  MockRepo() {
    _seedDemoData();
  }

  // ---------- Core CRUD used by UI ----------
  String createRequest({
    required String dentistId,
    required List<MaterialItem> items,
    required double maxDistanceKm,
  }) {
    final id = _uuid.v4();
    _requests.add(RequestItem(
      id: id,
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

  void completeRequest(String requestId) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    _requests[idx] =
        _requests[idx].copyWith(status: RequestStatus.completed);
  }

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

  // ---------- Demo seeds ----------
  void _seedDemoData() {
    final dentist = users.firstWhere((u) => u.role == Role.dentist);
    final supplierA = users.firstWhere((u) => u.name == 'Smile Supplies Ltd');
    final supplierB = users.firstWhere((u) => u.name == 'FastDent Supplier');
    final lab = users.firstWhere((u) => u.role == Role.lab);

    // 1) Open request (materials) – has multiple bids, none accepted yet
    final r1 = RequestItem(
      id: _uuid.v4(),
      dentistId: dentist.id,
      status: RequestStatus.requested,
      items: [catalog[0], catalog[1], catalog[4]],
      maxDistanceKm: 20,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    );
    _requests.add(r1);
    _bids.addAll([
      Bid(
        id: _uuid.v4(),
        requestId: r1.id,
        supplierId: supplierA.id,
        price: 42.50,
        eta: '2h',
        createdAt: DateTime.now().subtract(const Duration(hours: 2, minutes: 30)),
      ),
      Bid(
        id: _uuid.v4(),
        requestId: r1.id,
        supplierId: supplierB.id,
        price: 39.90,
        eta: '1h 30m',
        createdAt: DateTime.now().subtract(const Duration(hours: 2, minutes: 5)),
      ),
    ]);
    _messages.addAll([
      ChatMessage(
        id: _uuid.v4(),
        requestId: r1.id,
        userId: dentist.id,
        text: 'Need A2 shade ASAP, thanks!',
        sentAt: DateTime.now().subtract(const Duration(hours: 2, minutes: 50)),
      ),
      ChatMessage(
        id: _uuid.v4(),
        requestId: r1.id,
        userId: supplierB.id,
        text: 'We can deliver in 90 minutes.',
        sentAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
    ]);

    // 2) Accepted request (lab pickup) – one accepted bid
    final r2 = RequestItem(
      id: _uuid.v4(),
      dentistId: dentist.id,
      status: RequestStatus.requested,
      items: [catalog[3], catalog[2]], // Zirconia block + trays
      maxDistanceKm: 35,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    );
    _requests.add(r2);
    final b2 = Bid(
      id: _uuid.v4(),
      requestId: r2.id,
      supplierId: lab.id,
      price: 120.00,
      eta: 'Today by 17:00',
      createdAt: DateTime.now().subtract(const Duration(hours: 4, minutes: 40)),
    );
    _bids.add(b2);
    acceptBid(r2.id, lab.id); // mark accepted
    _messages.addAll([
      ChatMessage(
        id: _uuid.v4(),
        requestId: r2.id,
        userId: lab.id,
        text: 'Courier can collect the impression in 45 minutes.',
        sentAt: DateTime.now().subtract(const Duration(hours: 4, minutes: 35)),
      ),
      ChatMessage(
        id: _uuid.v4(),
        requestId: r2.id,
        userId: dentist.id,
        text: 'Great, we’ll have it ready at reception.',
        sentAt: DateTime.now().subtract(const Duration(hours: 4, minutes: 30)),
      ),
    ]);

    // 3) Completed request (materials) – shows Completed state
    final r3 = RequestItem(
      id: _uuid.v4(),
      dentistId: dentist.id,
      status: RequestStatus.requested,
      items: [catalog[0], catalog[2]],
      maxDistanceKm: 15,
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    );
    _requests.add(r3);
    final b3 = Bid(
      id: _uuid.v4(),
      requestId: r3.id,
      supplierId: supplierA.id,
      price: 55.00,
      eta: 'Yesterday 15:00',
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 1, minutes: 40)),
    );
    _bids.add(b3);
    acceptBid(r3.id, supplierA.id);
    completeRequest(r3.id); // mark completed
    _messages.add(
      ChatMessage(
        id: _uuid.v4(),
        requestId: r3.id,
        userId: supplierA.id,
        text: 'Delivered to front desk, invoice emailed.',
        sentAt: DateTime.now().subtract(const Duration(days: 1, hours: 1, minutes: 30)),
      ),
    );
  }
}