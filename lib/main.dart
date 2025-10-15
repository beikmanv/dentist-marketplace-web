
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:intl/intl.dart';
import 'i18n.dart'; // our bilingual labels
import 'package:flutter_animate/flutter_animate.dart'; // animations
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


// ====== MODELS ======
enum Role { dentist, supplier, lab }

enum RequestStatus { requested, accepted, completed }

class User {
  final String id;
  final String name;
  final Role role;
  final LatLng location; // simple mock location
  const User({required this.id, required this.name, required this.role, required this.location});
}

class MaterialItem {
  final String id;
  final String name;
  const MaterialItem(this.id, this.name);
}

class Bid {
  final String id;
  final String requestId;
  final String supplierId; // supplier or lab
  final double price;
  final String eta; // text like "2h"
  final DateTime createdAt;
  const Bid({
    required this.id,
    required this.requestId,
    required this.supplierId,
    required this.price,
    required this.eta,
    required this.createdAt,
  });
}

class ChatMessage {
  final String id;
  final String requestId;
  final String userId;
  final String text;
  final DateTime sentAt;
  const ChatMessage({
    required this.id,
    required this.requestId,
    required this.userId,
    required this.text,
    required this.sentAt,
  });
}

class RequestItem {
  final String id;
  final String dentistId;
  final String? acceptedSupplierId; // null until accepted
  final RequestStatus status;
  final List<MaterialItem> items;
  final double maxDistanceKm; // search radius
  final DateTime createdAt;
  const RequestItem({
    required this.id,
    required this.dentistId,
    this.acceptedSupplierId,
    required this.status,
    required this.items,
    required this.maxDistanceKm,
    required this.createdAt,
  });

  RequestItem copyWith({
    String? acceptedSupplierId,
    RequestStatus? status,
  }) => RequestItem(
    id: id,
    dentistId: dentistId,
    acceptedSupplierId: acceptedSupplierId ?? this.acceptedSupplierId,
    status: status ?? this.status,
    items: items,
    maxDistanceKm: maxDistanceKm,
    createdAt: createdAt,
  );
}

// ====== MOCK DATA / REPOSITORY (seeded) ======
class MockRepo {
  final _uuid = const Uuid();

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


final repoProvider = Provider<MockRepo>((ref) => MockRepo());
final currentUserProvider = StateProvider<User?>((ref) => null);

final requestsProvider = StateProvider<List<RequestItem>>((ref) => ref.read(repoProvider).requests);

final bidsForProvider = Provider.family<List<Bid>, String>((ref, requestId) => ref.read(repoProvider).bidsFor(requestId));
final chatForProvider = Provider.family<List<ChatMessage>, String>((ref, requestId) => ref.read(repoProvider).chatFor(requestId));

// ====== ROUTER ======

// add this near your providers
class RouterNotifier extends ChangeNotifier {
  RouterNotifier(this.ref) {
    // re-run redirect() whenever currentUserProvider changes
    ref.listen<User?>(currentUserProvider, (prev, next) {
      notifyListeners();
    });
  }
  final Ref ref;
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) => RouterNotifier(ref));

// update buildRouter to use the notifier
GoRouter buildRouter(WidgetRef ref) {
  final notifier = ref.read(routerNotifierProvider);
  return GoRouter(
    initialLocation: '/',
    refreshListenable: notifier, // <- replaces GoRouterRefreshStream
    routes: [
      GoRoute(path: '/', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
      GoRoute(path: '/request/new', builder: (_, __) => const NewRequestScreen()),
      GoRoute(path: '/requests', builder: (_, __) => const RequestsInboxScreen()),
      GoRoute(path: '/request/:id', builder: (_, s) => RequestDetailScreen(requestId: s.pathParameters['id']!)),
      GoRoute(path: '/map/:id', builder: (_, s) => MapScreen(requestId: s.pathParameters['id']!)),
    ],
    redirect: (context, state) {
      final user = ref.read(currentUserProvider);
      final loggingIn = state.fullPath == '/';
      if (user == null && !loggingIn) return '/';
      if (user != null && loggingIn) return '/home';
      return null;
    },
  );
}

// ====== UI ======
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: DentalApp()));
}

class DentalApp extends ConsumerWidget {
  const DentalApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = buildRouter(ref);
    return MaterialApp.router(
      title: 'Dental Marketplace MVP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Login (Demo)')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Choose a demo user to sign in:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  for (final u in repo.users)
                    ListTile(
                      title: Text(u.name),
                      subtitle: Text(u.role.name.toUpperCase()),
                      trailing: const Icon(Icons.login),
                      onTap: () {
                        ref.read(currentUserProvider.notifier).state = u;
                        context.go('/home');
                      },
                    ),
                  const SizedBox(height: 8),
                  const Text('No passwords needed in this demo. Roles drive the UI.')
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =========================
// HomeScreen + helpers (dentist: only two buttons)
// =========================
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final isDentist = user!.role == Role.dentist;

    final actions = <Widget>[
      // Dentist sees only two actions
      if (isDentist)
        _ActionCard(
          title: t('home.action.materialOrder.title'),
          icon: Icons.shopping_cart_checkout,
          onTap: () => context.push('/request/new'),
          subtitle: t('home.action.materialOrder.sub'),
        ),
      if (isDentist)
        _ActionCard(
          title: t('home.action.labRequest.title'),
          icon: Icons.biotech,
          onTap: () => context.push('/request/new'),
          subtitle: t('home.action.labRequest.sub'),
        ),

      // Non-dentist roles (supplier/lab) keep “Browse” + “My Requests”
      if (!isDentist)
        _ActionCard(
          title: t('home.action.browse.title'),
          icon: Icons.list_alt,
          onTap: () => context.push('/requests'),
          subtitle: t('home.action.browse.sub'),
        ),
      if (!isDentist)
        _ActionCard(
          title: t('home.action.myRequests.title'),
          icon: Icons.inbox,
          onTap: () => context.push('/requests'),
          subtitle: t('home.action.myRequests.sub'),
        ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.medical_services, size: 22),
            const SizedBox(width: 8),
            Text(
              t('app.title'),
              style: Theme.of(context)
                  .textTheme
                  .titleLarge!
                  .copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(currentUserProvider.notifier).state = null;
              context.go('/');
            },
            tooltip: t('action.logout'),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8FBFF), Color(0xFFEFF6FF)],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Hero
                    Animate(
                      effects: const [FadeEffect(duration: Duration(milliseconds: 300))],
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 24, offset: const Offset(0, 10))],
                        ),
                        child: LayoutBuilder(
                          builder: (context, c) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        t('home.headline'),
                                        style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w800),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        t('home.subhead'),
                                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.black54),
                                      ),
                                      const SizedBox(height: 16),
                                      Wrap(
                                        spacing: 10,
                                        runSpacing: 10,
                                        children: [
                                          FilledButton.icon(
                                            onPressed: () => context.push(isDentist ? '/request/new' : '/requests'),
                                            icon: const Icon(Icons.flash_on),
                                            label: Text(t('home.getStarted')),
                                          ),
                                          FilledButton.tonalIcon(
                                            onPressed: () => context.push('/requests'),
                                            icon: const Icon(Icons.visibility),
                                            label: Text(t('home.viewRequests')),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (c.maxWidth > 800)
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 24),
                                      child: Animate(
                                        effects: const [
                                          FadeEffect(duration: Duration(milliseconds: 400)),
                                          SlideEffect(begin: Offset(0, .1), end: Offset.zero, duration: Duration(milliseconds: 400)),
                                        ],
                                        child: const _HeroGraphic(),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Actions
                    LayoutBuilder(
                      builder: (context, c) {
                        final crossAxisCount = c.maxWidth > 1000 ? 3 : c.maxWidth > 700 ? 2 : 1;
                        return Animate(
                          effects: const [FadeEffect(duration: Duration(milliseconds: 350))],
                          child: GridView.count(
                            crossAxisCount: crossAxisCount,
                            childAspectRatio: 1.9,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            children: actions,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroGraphic extends StatelessWidget {
  const _HeroGraphic();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF60A5FA)]),
        ),
        child: const Stack(
          children: [
            Positioned.fill(child: Icon(Icons.map, size: 160, color: Colors.white24)),
            Align(alignment: Alignment.center, child: Icon(Icons.local_shipping, size: 80, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  const _ActionCard({required this.title, required this.subtitle, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.white, Color(0xFFF6FAFF)]),
          ),
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(subtitle, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black54)),
                ]),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}




// =========================
// NewRequestScreen with Cart + Scope presets
// =========================
enum SearchScopeType { radius, city, country }

class NewRequestScreen extends ConsumerStatefulWidget {
  const NewRequestScreen({super.key});

  @override
  ConsumerState<NewRequestScreen> createState() => _NewRequestScreenState();
}

class _NewRequestScreenState extends ConsumerState<NewRequestScreen> {
  // Stepper: 0 = select, 1 = cart/confirm
  int step = 0;

  // Material selection & quantities
  final List<MaterialItem> selected = [];
  final Map<String, int> quantities = {}; // materialId -> qty

  // Distance + scope
  double radius = 20;
  SearchScopeType scope = SearchScopeType.radius;

  void _toggleItem(MaterialItem m, bool isSelected) {
    setState(() {
      if (isSelected) {
        selected.add(m);
        quantities[m.id] = (quantities[m.id] ?? 0) == 0 ? 1 : quantities[m.id]!;
      } else {
        selected.remove(m);
        quantities.remove(m.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(repoProvider);

    return Scaffold(
      appBar: AppBar(title: Text(t('newRequest.title'))),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Scope presets
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(t('newRequest.maxDistance'), style: const TextStyle(fontWeight: FontWeight.w600)),
                      ChoiceChip(
                        label: const Text('20 km'),
                        selected: scope == SearchScopeType.radius && radius == 20,
                        onSelected: (_) => setState(() { scope = SearchScopeType.radius; radius = 20; }),
                      ),
                      ChoiceChip(
                        label: const Text('Aynı şehir (Same city)'),
                        selected: scope == SearchScopeType.city,
                        onSelected: (_) => setState(() { scope = SearchScopeType.city; }),
                      ),
                      ChoiceChip(
                        label: const Text('Tüm ülke (Nationwide)'),
                        selected: scope == SearchScopeType.country,
                        onSelected: (_) => setState(() { scope = SearchScopeType.country; }),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                if (scope == SearchScopeType.radius)
                  Row(
                    children: [
                      Expanded(
                        child: Slider(
                          min: 1,
                          max: 200,
                          divisions: 199,
                          value: radius,
                          label: radius.toStringAsFixed(0),
                          onChanged: (v) => setState(() => radius = v),
                        ),
                      ),
                      SizedBox(width: 80, child: Text('${radius.toStringAsFixed(0)} km')),
                    ],
                  ),

                const SizedBox(height: 12),

                // Step controls
                Row(
                  children: [
                    FilterChip(
                      label: Text(step == 0 ? '1) ${t('newRequest.selectMaterials')}' : '1) ${t('newRequest.selectMaterials')}'),
                      selected: step == 0,
                      onSelected: (_) => setState(() => step = 0),
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text('2) Sepet / Onay (Cart / Confirm)'),
                      selected: step == 1,
                      onSelected: selected.isNotEmpty ? (_) => setState(() => step = 1) : null,
                    ),
                    const Spacer(),
                    if (step == 0)
                      FilledButton.icon(
                        icon: const Icon(Icons.arrow_forward),
                        onPressed: selected.isEmpty ? null : () => setState(() => step = 1),
                        label: const Text('Sepete Git (Go to Cart)'),
                      ),
                    if (step == 1)
                      FilledButton.tonalIcon(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => setState(() => step = 0),
                        label: const Text('Geri (Back)'),
                      ),
                  ],
                ),

                const SizedBox(height: 12),
                const Divider(),

                // Step content
                Expanded(
                  child: step == 0 ? _buildSelect(repo) : _buildCart(repo),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelect(MockRepo repo) {
    return ListView(
      children: [
        Text(t('newRequest.selectMaterials'), style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final m in repo.catalog)
              FilterChip(
                label: Text(m.name),
                selected: selected.contains(m),
                onSelected: (v) => _toggleItem(m, v),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildCart(MockRepo repo) {
    final cartItems = selected;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Sepet (Cart)', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.separated(
            itemCount: cartItems.length,
            separatorBuilder: (_, __) => const SizedBox(height: 6),
            itemBuilder: (_, i) {
              final m = cartItems[i];
              return Card(
                child: ListTile(
                  title: Text(m.name),
                  subtitle: Text('ID: ${m.id}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () {
                          final q = (quantities[m.id] ?? 1);
                          if (q > 1) {
                            setState(() => quantities[m.id] = q - 1);
                          } else {
                            setState(() {
                              selected.remove(m);
                              quantities.remove(m.id);
                            });
                          }
                        },
                      ),
                      Text('${quantities[m.id] ?? 1}'),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => setState(() => quantities[m.id] = (quantities[m.id] ?? 1) + 1),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Spacer(),
            FilledButton.icon(
              icon: const Icon(Icons.send),
              label: Text(t('newRequest.post')),
              onPressed: cartItems.isEmpty
                  ? null
                  : () {
                final dentistId = ref.read(currentUserProvider)!.id;
                // For the mock: we ignore qty in data model but keep it user-facing.
                final id = ref.read(repoProvider).createRequest(
                  dentistId: dentistId,
                  items: List.of(cartItems),
                  maxDistanceKm: scope == SearchScopeType.radius ? radius : (scope == SearchScopeType.city ? 9999 : 999999),
                );
                ref.invalidate(requestsProvider);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('snack.requestPosted'))));
                context.go('/request/$id');
              },
            ),
          ],
        ),
      ],
    );
  }
}


class RequestsInboxScreen extends ConsumerWidget {
  const RequestsInboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final requests = repo.requests;

    List<RequestItem> visible;
    if (user.role == Role.dentist) {
      visible = requests.where((r) => r.dentistId == user.id).toList();
    } else {
      // supplier/lab sees all open requests within 200 km for demo
      visible = requests.where((r) => r.status == RequestStatus.requested).toList();
    }

    String statusLabel(RequestStatus s) => switch (s) {
      RequestStatus.requested => 'Requested',
      RequestStatus.accepted => 'Accepted',
      RequestStatus.completed => 'Completed',
    };

    User findUser(String id) => repo.users.firstWhere((u) => u.id == id);

    return Scaffold(
      appBar: AppBar(title: const Text('Requests')),
      floatingActionButton: user.role == Role.dentist
          ? FloatingActionButton.extended(
        onPressed: () => context.push('/request/new'),
        label: const Text('New Request'),
        icon: const Icon(Icons.add),
      )
          : null,
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: visible.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final r = visible[i];
          final created = DateFormat('MMM d, HH:mm').format(r.createdAt);
          final dentist = findUser(r.dentistId);
          return Card(
            child: ListTile(
              title: Text('Materials: ${r.items.map((e) => e.name).join(', ')}'),
              subtitle: Text('By ${dentist.name} • ${statusLabel(r.status)} • ${created} • ${r.maxDistanceKm.toStringAsFixed(0)} km radius'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/request/${r.id}'),
            ),
          );
        },
      ),
    );
  }
}

// =========================
// RequestDetailScreen with Tabs (Details / Bids / Files) + Min-Price validation
// =========================
class RequestDetailScreen extends ConsumerWidget {
  final String requestId;
  const RequestDetailScreen({super.key, required this.requestId});

  // Simple mock min price table by material name (can move to repo later)
  double _minPriceForItems(List<MaterialItem> items) {
    final table = <String, double>{
      'Composite Resin A2': 30,
      'Alginate Powder': 10,
      'Impression Trays': 15,
      'Zirconia Block 98mm': 80,
      'Etching Gel 37%': 8,
    };
    double sum = 0;
    for (final m in items) {
      sum += table[m.name] ?? 0;
    }
    return sum;
  }

  String _statusLabel(RequestStatus s) => switch (s) {
    RequestStatus.requested => t('status.requested'),
    RequestStatus.accepted => t('status.accepted'),
    RequestStatus.completed => t('status.completed'),
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final r = repo.requests.firstWhere((e) => e.id == requestId);
    final bids = repo.bidsFor(requestId)..sort((a, b) => a.price.compareTo(b.price));

    final isDentist = user.role == Role.dentist;
    final accepted = r.acceptedSupplierId;
    final acceptedBid = accepted == null ? null : bids.where((b) => b.supplierId == accepted).toList();

    final minPrice = _minPriceForItems(r.items);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('${t('detail.title.prefix')}${r.id.substring(0, 6)}'),
          bottom: const TabBar(tabs: [
            Tab(text: 'Detaylar (Details)'),
            Tab(text: 'Teklifler (Bids)'),
            Tab(text: 'Dosyalar (Files)'),
          ]),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(children: [
              FilledButton.tonal(
                onPressed: () => context.push('/map/${r.id}'),
                child: Text(t('action.map')),
              ),
              const SizedBox(width: 8),
              FilledButton.tonal(
                onPressed: () => showDialog(context: context, builder: (_) => ChatDialog(requestId: r.id)),
                child: Text(t('action.chat')),
              ),
              const Spacer(),
              if (isDentist && r.status == RequestStatus.accepted)
                FilledButton(
                  onPressed: () {
                    repo.completeRequest(r.id);
                    (ref as dynamic).invalidate(requestsProvider);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('action.completed'))));
                  },
                  child: Text(t('action.markCompleted')),
                ),
            ]),
          ),
        ),
        body: TabBarView(
          children: [
            // ---------- TAB 1: DETAILS ----------
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Wrap(spacing: 12, runSpacing: 12, children: <Widget>[
                  _InfoBadge(icon: Icons.person, label: t('detail.dentist'), value: repo.users.firstWhere((u) => u.id == r.dentistId).name),
                  _InfoBadge(icon: Icons.flag, label: 'Durum (Status)', value: _statusLabel(r.status)),
                  _InfoBadge(icon: Icons.place, label: t('detail.radius'), value: '${r.maxDistanceKm.toStringAsFixed(0)} km'),
                ]),
                const SizedBox(height: 12),
                Text(t('detail.materials'), style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, children: r.items.map((e) => Chip(label: Text(e.name))).toList()),
              ],
            ),

            // ---------- TAB 2: BIDS ----------
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(children: [
                  Text(t('detail.bids'), style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(width: 8),
                  if (accepted != null) Chip(label: Text('${t('detail.accepted')}: ${repo.users.firstWhere((u) => u.id == accepted).name}')),
                ]),
                const SizedBox(height: 8),
                if (bids.isEmpty) const Text('Henüz teklif yok. (No bids yet.)'),
                for (final b in bids)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.local_shipping),
                      title: Text(repo.users.firstWhere((u) => u.id == b.supplierId).name),
                      subtitle: Text('£${b.price.toStringAsFixed(2)} • ETA ${b.eta} • ${DateFormat('HH:mm').format(b.createdAt)}'),
                      trailing: isDentist && r.acceptedSupplierId == null
                          ? FilledButton(
                        onPressed: () {
                          repo.acceptBid(r.id, b.supplierId);
                          (ref as dynamic).invalidate(requestsProvider);
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Teklif kabul edildi. (Bid accepted.)')));
                        },
                        child: Text(t('action.accept')),
                      )
                          : (r.acceptedSupplierId == b.supplierId ? const Icon(Icons.verified, color: Colors.green) : const SizedBox.shrink()),
                    ),
                  ),
                if (!isDentist && r.status == RequestStatus.requested)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: _BidComposer(
                      requestId: r.id,
                      supplierId: ref.read(currentUserProvider)!.id,
                      minPrice: minPrice,
                    ),
                  ),
                if (acceptedBid != null && acceptedBid.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text('Kabul edilen teklif: £${acceptedBid.first.price.toStringAsFixed(2)} (ETA ${acceptedBid.first.eta})'
                        ' (Accepted bid)'),
                  ),
                const SizedBox(height: 12),
                if (minPrice > 0)
                  Text('Asgari toplam fiyat: £${minPrice.toStringAsFixed(2)} (Minimum total price)', style: const TextStyle(color: Colors.black54)),
              ],
            ),

            // ---------- TAB 3: FILES (placeholder) ----------
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('Dosyalar (Files)', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.upload_file),
                    title: const Text('Dosya yükleme (Upload) — Demo'),
                    subtitle: const Text('Gerçek sürümde: STL/PLY/DICOM yükleme, önizleme, sürümleme. (In full version: upload & preview)'),
                    trailing: FilledButton.tonal(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Demo: Yükleme kapalı. (Upload disabled in demo.)')),
                        );
                      },
                      child: const Text('Yükle (Upload)'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable info badge (chip)
class _InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoBadge({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text('$label: $value'));
  }
}

// Bid composer with min-price validation
class _BidComposer extends ConsumerStatefulWidget {
  final String requestId;
  final String supplierId;
  final double minPrice;
  const _BidComposer({required this.requestId, required this.supplierId, required this.minPrice});

  @override
  ConsumerState<_BidComposer> createState() => _BidComposerState();
}

class _BidComposerState extends ConsumerState<_BidComposer> {
  final priceCtrl = TextEditingController();
  final etaCtrl = TextEditingController(text: '2h');

  @override
  Widget build(BuildContext context) {
    final minPrice = widget.minPrice;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (minPrice > 0)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text('Asgari toplam fiyat: £${minPrice.toStringAsFixed(2)} (Minimum total price)', style: const TextStyle(color: Colors.black54)),
          ),
        Row(children: [
          SizedBox(
            width: 160,
            child: TextField(
              controller: priceCtrl,
              decoration: InputDecoration(prefixText: '£', labelText: t('bid.price')),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 140,
            child: TextField(
              controller: etaCtrl,
              decoration: InputDecoration(labelText: t('bid.eta')),
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: () {
              final price = double.tryParse(priceCtrl.text);
              if (price == null) return;
              if (price < minPrice) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('Asgari fiyat £${minPrice.toStringAsFixed(2)}. (Minimum price)'),
                ));
                return;
              }
              ref.read(repoProvider).addBid(
                requestId: widget.requestId,
                supplierId: widget.supplierId,
                price: price,
                eta: etaCtrl.text,
              );
              priceCtrl.clear();
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('snack.bidSent'))));
              setState(() {});
            },
            child: Text(t('action.send')),
          )
        ]),
      ],
    );
  }
}


class ChatDialog extends ConsumerStatefulWidget {
  final String requestId;
  const ChatDialog({super.key, required this.requestId});

  @override
  ConsumerState<ChatDialog> createState() => _ChatDialogState();
}

class _ChatDialogState extends ConsumerState<ChatDialog> {
  final ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final msgs = ref.watch(repoProvider).chatFor(widget.requestId);
    final me = ref.watch(currentUserProvider)!;
    return AlertDialog(
      title: const Text('Request Chat'),
      content: SizedBox(
        width: 600,
        height: 400,
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: msgs.length,
                itemBuilder: (_, i) {
                  final m = msgs[i];
                  final isMe = m.userId == me.id;
                  final who = ref.read(repoProvider).users.firstWhere((u) => u.id == m.userId).name;
                  return Align(
                    alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isMe ? Colors.blue.shade50 : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(who, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                        Text(m.text),
                        Text(DateFormat('HH:mm').format(m.sentAt), style: const TextStyle(fontSize: 11, color: Colors.black45)),
                      ]),
                    ),
                  );
                },
              ),
            ),
            Row(children: [
              Expanded(
                child: TextField(
                  controller: ctrl,
                  decoration: const InputDecoration(hintText: 'Message...'),
                  onSubmitted: (_) => _send(),
                ),
              ),
              IconButton(onPressed: _send, icon: const Icon(Icons.send))
            ])
          ],
        ),
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
    );
  }

  void _send() {
    final text = ctrl.text.trim();
    if (text.isEmpty) return;
    ref.read(repoProvider).addMessage(requestId: widget.requestId, userId: ref.read(currentUserProvider)!.id, text: text);
    ctrl.clear();
    setState(() {});
  }
}

class MapScreen extends ConsumerWidget {
  final String requestId;
  const MapScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final r = repo.requests.firstWhere((e) => e.id == requestId);
    final dentist = repo.users.firstWhere((u) => u.id == r.dentistId);

    // If accepted, show supplier/lab; else show nearby suppliers as demo
    final markers = <Marker>[
      Marker(
        point: dentist.location,
        width: 40,
        height: 40,
        child: const Icon(Icons.home, size: 36, color: Colors.blue),
      ),
    ];

    if (r.acceptedSupplierId != null) {
      final s = repo.users.firstWhere((u) => u.id == r.acceptedSupplierId);
      markers.add(Marker(point: s.location, width: 40, height: 40, child: const Icon(Icons.local_shipping, size: 36, color: Colors.green)));
    } else {
      for (final u in repo.users.where((u) => u.role != Role.dentist)) {
        markers.add(Marker(point: u.location, width: 30, height: 30, child: const Icon(Icons.place)));
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Live Map (Demo)')),
      body: FlutterMap(
        options: MapOptions(initialCenter: dentist.location, initialZoom: 12),
        children: [
          TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.example.app'),
          MarkerLayer(markers: markers),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoChip({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text('$label: $value'));
  }
}
