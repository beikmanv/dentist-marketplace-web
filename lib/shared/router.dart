import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/providers.dart';

// Auth & role
import '../features/auth/auth_screen.dart';
import '../features/auth/role_gate.dart';
import '../features/auth/widgets/role_selector.dart';

// Dentist
import '../features/dentist/dentist_home_screen.dart';
import '../features/dentist/materials/pages/materials_one_select.dart';
import '../features/dentist/materials/pages/materials_two_confirm.dart';
import '../features/requests/request_detail_screen.dart';

// Supplier
import '../features/supplier/supplier_home_screen.dart';
import '../features/supplier/supplier_rfq_feed_screen.dart';
import '../features/supplier/supplier_compose_offer_screen.dart';


// Map & Chat
import '../features/map/map_screen.dart';
import '../features/chat/chat_dialog.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/auth',
    routes: [
      GoRoute(path: '/auth', builder: (_, __) => const AuthScreen()),
      GoRoute(path: '/', builder: (_, __) => const RoleGate()),

      // Dentist
      GoRoute(path: '/dentist/home', builder: (_, __) => const DentistHomeScreen()),

      // --- Materials flow (new) ---
      // Keep the old URL as an alias so existing buttons keep working.
      GoRoute(path: '/material/new', builder: (_, __) => const MaterialsOneSelectPage()),
      // Preferred new, explicit dentist-scoped paths:
      GoRoute(path: '/dentist/materials/select', builder: (_, __) => const MaterialsOneSelectPage()),
      GoRoute(path: '/dentist/materials/confirm', builder: (_, __) => const MaterialsTwoConfirmPage()),
      GoRoute(path: '/material/new',      builder: (_, __) => const MaterialsOneSelectPage()),
      GoRoute(path: '/material/confirm',  builder: (_, s)  => const MaterialsTwoConfirmPage()),


      // // Labs
      // GoRoute(path: '/laboratory/list', builder: (_, __) => const LabListScreen()),
      // GoRoute(
      //   path: '/laboratory/:labId/profile',
      //   builder: (_, s) => LabProfileScreen(labId: s.pathParameters['labId']!),
      // ),
      // GoRoute(
      //   path: '/laboratory/new/:labId',
      //   builder: (_, s) => LabCaseNewScreen(labId: s.pathParameters['labId']!),
      // ),

      // Supplier
      GoRoute(path: '/supplier/home', builder: (_, __) => const SupplierHomeScreen()),
      GoRoute(path: '/supplier/rfqs', builder: (_, __) => const SupplierRfqFeedScreen()),
      GoRoute(
        path: '/supplier/rfq/:id',
        builder: (_, s) => SupplierComposeOfferScreen(rfqId: s.pathParameters['id']!),
      ),

      // Map & Chat & Requests
      GoRoute(path: '/map', builder: (_, __) => const MapScreen()),
      GoRoute(
        path: '/chat/:requestId',
        builder: (_, s) => ChatDialog(requestId: s.pathParameters['requestId']!),
      ),
      GoRoute(
        path: '/request/:id',
        builder: (_, s) => RequestDetailScreen(requestId: s.pathParameters['id']!),
      ),
    ],
    redirect: (context, state) {
      final container = ProviderScope.containerOf(context);
      final user = container.read(currentUserProvider);
      final goingAuth = state.matchedLocation == '/auth';
      if (user == null && !goingAuth) return '/auth';
      if (user != null && goingAuth) return '/';
      return null;
    },
  );
});
