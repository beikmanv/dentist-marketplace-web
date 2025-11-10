// lib/core/providers.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:latlong2/latlong.dart';
import '../data/models.dart';

// lib/router.dart
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Core/providers (uses authStateProvider)
import '../core/providers.dart';

// Auth & role
import '../features/auth/auth_screen.dart';
import '../features/auth/role_gate.dart';

// Dentist
import '../features/dentist/home/dentist_home_screen.dart';
import '../features/dentist/materials/pages/materials_one_select.dart';
import '../features/dentist/materials/pages/materials_two_confirm.dart';
import '../features/dentist/lab/pages/lab_directory.dart';
import '../features/dentist/lab/pages/lab_request_confirm.dart';

// Laboratory
import '../features/laboratory/laboratory_home_screen.dart';
import '../features/laboratory/profile/laboratory_profile_screen.dart';

// Supplier
import '../features/supplier/supplier_home_screen.dart';
import '../features/supplier/pages/rfq_feed_page.dart';
import '../features/supplier/pages/rfq_detail_supplier.dart';

// Requests
import '../features/requests/request_inbox_screen.dart';
import '../features/requests/request_board_screen.dart';
import '../features/requests/request_detail_screen.dart';

// Map & Chat
import '../features/map/map_screen.dart';
import '../features/chat/chat_dialog.dart';

/// Raw Firebase user stream (User?)
final firebaseUserProvider = StreamProvider<User?>(
      (ref) => FirebaseAuth.instance.authStateChanges(),
);

/// Domain user stream (AppUser?) enriched with role from Firestore users/{uid}
final currentUserProvider = StreamProvider<AppUser?>((ref) async* {
  // Stream Firebase auth state
  await for (final user in ref.watch(firebaseUserProvider.stream)) {
    if (user == null) {
      yield null;
      continue;
    }
    try {
      final snap = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final data = snap.data() ?? const <String, dynamic>{};

      final roleStr = (data['role'] as String?)?.toLowerCase() ?? 'dentist';
      final role = Role.values.firstWhere(
            (r) => r.name == roleStr,
        orElse: () => Role.dentist,
      );

      final name = (data['name'] as String?) ??
          user.displayName ??
          (user.email ?? 'User');
      final email = (data['email'] as String?) ?? (user.email ?? '');

      // Defensive lat/lng parsing with sane defaults (Istanbul)
      final double lat =
      (data['lat'] is num) ? (data['lat'] as num).toDouble() : 41.0082;
      final double lng =
      (data['lng'] is num) ? (data['lng'] as num).toDouble() : 28.9784;

      yield AppUser(
        id: user.uid,
        name: name,
        email: email,                // ✅ required now
        role: role,
        location: LatLng(lat, lng),  // ✅ non-null LatLng
        rating: (data['rating'] is num)
            ? (data['rating'] as num).toDouble()
            : null,
        about: data['about'] as String?,
      );
    } catch (_) {
      // Fallback minimal user if Firestore read fails
      yield AppUser(
        id: user.uid,
        name: user.displayName ?? (user.email ?? 'User'),
        email: user.email ?? '',
        role: Role.dentist,
        location: const LatLng(41.0082, 28.9784),
      );
    }
  }
});

/// Listenable wrapper so GoRouter re-evaluates redirects when auth changes
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _sub = stream.asBroadcastStream().listen((_) => notifyListeners());
  }
  late final StreamSubscription<dynamic> _sub;
  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  // 🔄 Use Firebase-backed auth for both refresh and the current user
  final authStream = ref.watch(firebaseUserProvider.stream);

  // Avoid touching .value directly to prevent issues during loading
  final appUser = ref.watch(currentUserProvider).maybeWhen(
    data: (u) => u,
    orElse: () => null,
  );

  String _roleHome(Role r) => switch (r) {
    Role.dentist  => '/dentist/home',
    Role.lab      => '/laboratory/home',
    Role.supplier => '/supplier/home',
  };

  return GoRouter(
    initialLocation: '/auth',
    refreshListenable: GoRouterRefreshStream(authStream),
    routes: [
      // Auth
      GoRoute(path: '/auth', builder: (_, __) => const AuthScreen()),
      GoRoute(path: '/', builder: (_, __) => const RoleGate()),

      // Dentist
      GoRoute(path: '/dentist/home', builder: (_, __) => const DentistHomeScreen()),

      // Materials (step 1 & step 2)
      GoRoute(path: '/material/new', builder: (_, __) => const MaterialsOneSelectPage()),
      GoRoute(
        path: '/material/new/confirm',
        builder: (context, state) => const MaterialsTwoConfirmPage(),
      ),

      // Requests
      GoRoute(
        path: '/request/:id',
        builder: (_, s) => RequestDetailScreen(requestId: s.pathParameters['id']!),
      ),

      // Map & Chat
      GoRoute(path: '/map', builder: (_, __) => const MapScreen()),
      GoRoute(
        path: '/chat/:requestId',
        builder: (_, s) => ChatDialog(requestId: s.pathParameters['requestId']!),
      ),

      GoRoute(
        path: '/labs',
        builder: (context, state) => const LabDirectoryPage(),
      ),
      GoRoute(
        path: '/labs/:labId/confirm',
        builder: (context, state) => LabRequestConfirmPage(
          labId: state.pathParameters['labId']!,
        ),
      ),

      GoRoute(
        path: '/requests',
        builder: (_, __) => const RequestsInboxScreen(),
      ),

      GoRoute(
        path: '/requests/board',
        builder: (_, __) => const RequestsBoardScreen(),
      ),

      // Laboratory home
      GoRoute(
        path: '/laboratory/home',
        builder: (_, __) => const LabHomeScreen(),
      ),

      GoRoute(
        path: '/laboratory/profile',
        builder: (_, __) => const LabProfileScreen(), // current lab profile
      ),
      GoRoute(
        path: '/laboratory/profile/:id',
        builder: (_, s) => LabProfileScreen(labId: s.pathParameters['id']),
      ),
      // Supplier home
      GoRoute(
        path: '/supplier/home',
        builder: (_, __) => const SupplierHomeScreen(),
      ),

// Supplier RFQ feed (open materials requests)
      GoRoute(
        path: '/supplier/rfq',
        builder: (_, __) => const RfqFeedPage(),
      ),

// Supplier RFQ detail / submit bid
      GoRoute(
        path: '/supplier/rfq/:id',
        builder: (_, s) => RfqDetailSupplier(requestId: s.pathParameters['id']!),
      ),

      // Laboratory: reuse shared Requests inbox for now
      GoRoute(path: '/laboratory/inbox', builder: (_, __) => const RequestsInboxScreen()),
      GoRoute(path: '/laboratory/requests', builder: (_, __) => const RequestsInboxScreen()),


    ],
    redirect: (context, state) {
      final loc = state.matchedLocation;
      final atAuth = loc == '/auth';
      final atRoot = loc == '/' || loc == '/home';

      // Not signed in → go to /auth (but don't loop)
      if (appUser == null) {
        return atAuth ? null : '/auth';
      }

      // Signed in → normalize entry points to the user's home
      if (atAuth || atRoot) {
        return _roleHome(appUser.role);
      }

      // Prevent visiting a different role's home; normalize to the correct one
      if (loc.startsWith('/dentist') && appUser.role != Role.dentist) {
        return _roleHome(appUser.role);
      }
      if (loc.startsWith('/laboratory') && appUser.role != Role.lab) {
        return _roleHome(appUser.role);
      }
      if (loc.startsWith('/supplier') && appUser.role != Role.supplier) {
        return _roleHome(appUser.role);
      }

      return null; // no redirect
    },
  );
});