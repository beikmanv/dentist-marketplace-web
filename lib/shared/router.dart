import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/providers.dart';
import '../features/dentist/dentist_home_screen.dart';

// Materials RFQ (dentist)
import '../features/material_rfq/material_new_screen.dart';
import '../features/material_rfq/material_offers_screen.dart';

// Lab case (dentist selects lab, no bidding)
import '../features/dentist/lab_case/lab_list_screen.dart';
import '../features/dentist/lab_case/lab_profile_screen.dart';
import '../features/dentist/lab_case/lab_case_new_screen.dart';

// Supplier (responds to materials RFQs)
import '../features/supplier/supplier_home_screen.dart';
import '../features/supplier/supplier_rfq_feed_screen.dart';
import '../features/supplier/supplier_compose_offer_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    routes: [
      // Start wherever you want (keep your Google login landing if you have it)
      GoRoute(path: '/', builder: (_, __) => const HomeScreen()),

      // Dentist routes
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

      // Supplier routes
      GoRoute(path: '/supplier', builder: (_, __) => const SupplierHomeScreen()),
      GoRoute(path: '/supplier/rfqs', builder: (_, __) => const SupplierRfqFeedScreen()),
      GoRoute(
        path: '/supplier/rfq/:id',
        builder: (_, s) => SupplierComposeOfferScreen(rfqId: s.pathParameters['id']!),
      ),
    ],
  );
});
