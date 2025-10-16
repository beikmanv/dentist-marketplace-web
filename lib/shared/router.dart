// lib/shared/router.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/role_gate.dart';

// Dentist
import '../features/dentist/dentist_home_screen.dart';
import '../features/dentist/lab_case/lab_list_screen.dart';
import '../features/dentist/lab_case/lab_profile_screen.dart';
import '../features/dentist/lab_case/lab_case_new_screen.dart';
import '../features/material_rfq/material_new_screen.dart';
import '../features/material_rfq/material_offers_screen.dart';

// Supplier
import '../features/supplier/supplier_home_screen.dart';
import '../features/supplier/supplier_rfq_feed_screen.dart';
import '../features/supplier/supplier_compose_offer_screen.dart';

// Lab
import '../features/lab/lab_home_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, __) => const RoleGate()),

      // Dentist
      GoRoute(path: '/dentist', builder: (_, __) => const DentistHomeScreen()),
      GoRoute(path: '/material/new', builder: (_, __) => const MaterialNewScreen()),
      GoRoute(path: '/material/:id/offers',
          builder: (_, s) => MaterialOffersScreen(rfqId: s.pathParameters['id']!)),
      GoRoute(path: '/lab/list', builder: (_, __) => const LabListScreen()),
      GoRoute(path: '/lab/:labId/profile',
          builder: (_, s) => LabProfileScreen(labId: s.pathParameters['labId']!)),
      GoRoute(path: '/lab/new/:labId',
          builder: (_, s) => LabCaseNewScreen(labId: s.pathParameters['labId']!)),

      // Supplier
      GoRoute(path: '/supplier', builder: (_, __) => const SupplierHomeScreen()),
      GoRoute(path: '/supplier/rfqs', builder: (_, __) => const SupplierRfqFeedScreen()),
      GoRoute(path: '/supplier/rfq/:id',
          builder: (_, s) => SupplierComposeOfferScreen(rfqId: s.pathParameters['id']!)),

      // Lab
      GoRoute(path: '/lab', builder: (_, __) => const LabHomeScreen()),
    ],
  );
});
