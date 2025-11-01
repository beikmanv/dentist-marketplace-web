import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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

// Requests (detail you already have)
import '../features/requests/request_inbox_screen.dart';
import '../features/requests/request_detail_screen.dart';

// Map & Chat (optional)
import '../features/map/map_screen.dart';
import '../features/chat/chat_dialog.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/dentist/home',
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
    
    

    // (optional) simple auth redirect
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