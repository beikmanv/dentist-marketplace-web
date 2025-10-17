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
import '../features/dentist/lab_case/lab_list_screen.dart';
import '../features/dentist/lab_case/lab_profile_screen.dart';
import '../features/dentist/lab_case/lab_case_new_screen.dart';
import '../features/material_rfq/material_new_screen.dart';
import '../features/material_rfq/material_offers_screen.dart';
import '../features/requests/request_detail_screen.dart';

// Supplier
import '../features/supplier/supplier_home_screen.dart';
import '../features/supplier/supplier_rfq_feed_screen.dart';
import '../features/supplier/supplier_compose_offer_screen.dart';

// Lab
import '../features/lab/lab_home_screen.dart';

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
      GoRoute(path: '/material/new', builder: (_, __) => const MaterialNewScreen()),
      GoRoute(
        path: '/material/:id/offers',
        builder: (_, s) => MaterialOffersScreen(rfqId: s.pathParameters['id']!),
      ),
      GoRoute(path: '/lab/list', builder: (_, __) => const LabListScreen()),
      GoRoute(
        path: '/lab/:labId/profile',
        builder: (_, s) => LabProfileScreen(labId: s.pathParameters['labId']!),
      ),
      GoRoute(
        path: '/lab/new/:labId',
        builder: (_, s) => LabCaseNewScreen(labId: s.pathParameters['labId']!),
      ),

      // Supplier
      GoRoute(path: '/supplier/home', builder: (_, __) => const SupplierHomeScreen()),
      GoRoute(path: '/supplier/rfqs', builder: (_, __) => const SupplierRfqFeedScreen()),
      GoRoute(
        path: '/supplier/rfq/:id',
        builder: (_, s) => SupplierComposeOfferScreen(rfqId: s.pathParameters['id']!),
      ),

      // Lab
      GoRoute(path: '/lab/home', builder: (_, __) => const LabHomeScreen()),

      // Map & Chat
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
