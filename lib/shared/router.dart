import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../core/providers.dart';
import '../data/models.dart';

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

// Requests (detail you already have)
import '../features/requests/request_inbox_screen.dart';
import '../features/requests/request_detail_screen.dart';

// Map & Chat (optional)
import '../features/map/map_screen.dart';
import '../features/chat/chat_dialog.dart';

import 'dart:async';
import 'package:flutter/foundation.dart';

/// Listenable wrapper for a Stream so GoRouter can refresh on auth changes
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
  // Watch Firebase-backed user and auth stream so router refreshes on sign-in/out
  final appUser = ref.watch(currentUserProvider);
  final authStream = ref.watch(authStateProvider.stream);

  return GoRouter(
    initialLocation: '/auth',
    refreshListenable: GoRouterRefreshStream(authStream),
    routes: [
      // Auth / Gate
      GoRoute(path: '/', builder: (_, __) => const RoleGate()),
      GoRoute(path: '/auth', builder: (_, __) => const AuthScreen()),

      // Dentist
      GoRoute(path: '/dentist/home', builder: (_, __) => const DentistHomeScreen()),

      // Materials (step 1 & step 2)
      GoRoute(path: '/material/new', builder: (_, __) => const MaterialsOneSelectPage()),
      GoRoute(path: '/material/new/confirm', builder: (_, __) => const MaterialsTwoConfirmPage()),

      // Requests
      GoRoute(
        path: '/request/:id',
        builder: (_, s) => RequestDetailScreen(requestId: s.pathParameters['id']!),
      ),
      GoRoute(path: '/requests', builder: (_, __) => const RequestsInboxScreen()),

      // Labs
      GoRoute(path: '/labs', builder: (_, __) => const LabDirectoryPage()),
      GoRoute(
        path: '/labs/:labId/confirm',
        builder: (_, s) => LabRequestConfirmPage(labId: s.pathParameters['labId']!),
      ),

      // Laboratory
      GoRoute(path: '/laboratory/home', builder: (_, __) => const LabHomeScreen()),
      GoRoute(path: '/laboratory/inbox', builder: (_, __) => const RequestsInboxScreen()),
      GoRoute(path: '/laboratory/requests', builder: (_, __) => const RequestsInboxScreen()),
      GoRoute(path: '/laboratory/profile', builder: (_, __) => const LabProfileScreen()),
      GoRoute(
        path: '/laboratory/profile/:id',
        builder: (_, s) => LabProfileScreen(labId: s.pathParameters['id']),
      ),

      // Supplier
      GoRoute(path: '/supplier/home', builder: (_, __) => const SupplierHomeScreen()),
      GoRoute(path: '/supplier/rfq', builder: (_, __) => const RfqFeedPage()),
      GoRoute(
        path: '/supplier/rfq/:id',
        builder: (_, s) => RfqDetailSupplier(requestId: s.pathParameters['id']!),
      ),

      // Map & Chat
      GoRoute(path: '/map', builder: (_, __) => const MapScreen()),
      GoRoute(
        path: '/chat/:requestId',
        builder: (_, s) => ChatDialog(requestId: s.pathParameters['requestId']!),
      ),
    ],
    redirect: (context, state) {
      final atAuth = state.matchedLocation == '/auth';
      // Not signed in → force /auth (except when already there)
      if (appUser == null) return atAuth ? null : '/auth';

      // Signed in: if at /auth, push to role home
      if (atAuth) {
        switch (appUser.role) {
          case Role.dentist:
            return '/dentist/home';
          case Role.supplier:
            return '/supplier/home';
          case Role.lab:
            return '/laboratory/home';
        }
      }

      // Otherwise stay on the requested route
      return null;
    },
  );
});