import 'package:dental_marketplace_mvp/features/auth/auth_screen.dart';
import 'package:dental_marketplace_mvp/features/auth/role_gate.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_guard.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/role_guard.dart';
import 'package:dental_marketplace_mvp/features/chat/chat_dialog.dart';
import 'package:dental_marketplace_mvp/features/dentist/home/dentist_home_screen.dart';
import 'package:dental_marketplace_mvp/features/dentist/lab/pages/lab_directory.dart';
import 'package:dental_marketplace_mvp/features/dentist/lab/pages/lab_request_confirm.dart';
import 'package:dental_marketplace_mvp/features/dentist/materials/pages/materials_one_select.dart';
import 'package:dental_marketplace_mvp/features/dentist/materials/pages/materials_two_confirm.dart';
import 'package:dental_marketplace_mvp/features/laboratory/laboratory_home_screen.dart';
import 'package:dental_marketplace_mvp/features/laboratory/profile/laboratory_profile_screen.dart';
import 'package:dental_marketplace_mvp/features/map/map_screen.dart';
import 'package:dental_marketplace_mvp/features/requests/request_board_screen.dart';
import 'package:dental_marketplace_mvp/features/requests/request_detail_screen.dart';
import 'package:dental_marketplace_mvp/features/requests/request_inbox_screen.dart';
import 'package:dental_marketplace_mvp/features/supplier/pages/rfq_detail_supplier.dart';
import 'package:dental_marketplace_mvp/features/supplier/pages/rfq_feed_page.dart';
import 'package:dental_marketplace_mvp/features/supplier/supplier_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router_providers.g.dart';

final navigatorKey = GlobalKey<NavigatorState>();
GoRouter? _previousRouter;

@riverpod
GoRouter router(Ref ref) {
  return _previousRouter = GoRouter(
    debugLogDiagnostics: true,
    initialLocation:
        _previousRouter?.routerDelegate.currentConfiguration.fullPath,
    navigatorKey: navigatorKey,
    routes: [
      // Auth
      GoRoute(path: '/auth', builder: (_, _) => const AuthScreen()),
      GoRoute(path: '/', builder: (_, _) => const RoleGate()),

      // Dentist
      GoRoute(
        path: '/dentist/home',
        builder: (_, _) => AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const DentistHomeScreen())),
      ),

      // Materials (step 1 & step 2)
      GoRoute(
        path: '/dentist/material/new',
        builder: (_, _) => AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const MaterialsOneSelectPage())),
      ),
      GoRoute(
        path: '/material/new/confirm',
        builder: (_, _) => AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const MaterialsTwoConfirmPage())),
      ),

      // Requests
      GoRoute(
        path: '/request/:id',
        builder: (_, state) => AuthGuard(fallbackRoute: '/auth', child: RequestDetailScreen(requestId: state.pathParameters['id']!)),
      ),

      // Map & Chat
      GoRoute(path: '/map', builder: (_, _) => AuthGuard(fallbackRoute: '/auth', child: const MapScreen())),
      GoRoute(
        path: '/chat/:requestId',
        builder: (_, state) =>
            AuthGuard(fallbackRoute: '/auth', child: ChatDialog(requestId: state.pathParameters['requestId']!)),
      ),

      GoRoute(
        path: '/dentist/labs',
        builder: (context, state) => AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const LabDirectoryPage())),
      ),
      GoRoute(
        path: '/dentist/labs/:labId/confirm',
        builder: (context, state) =>
            AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: LabRequestConfirmPage(labId: state.pathParameters['labId']!))),
      ),

      GoRoute(
        path: '/requests',
        builder: (_, _) => AuthGuard(fallbackRoute: '/auth', child: const RequestsInboxScreen()),
      ),

      GoRoute(
        path: '/requests/board',
        builder: (_, _) => AuthGuard(fallbackRoute: '/auth', child: const RequestsBoardScreen()),
      ),

      // Laboratory home
      GoRoute(
        path: '/lab/home',
        builder: (_, _) =>  AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const LabHomeScreen())),
      ),

      GoRoute(
        path: '/lab/profile',
        builder: (_, _) =>  AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const LabProfileScreen())), // current lab profile
      ),
      GoRoute(
        path: '/lab/profile/:id',
        builder: (_, s) =>  AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: LabProfileScreen(labId: s.pathParameters['id']))),
      ),
      // Supplier home
      GoRoute(
        path: '/supplier/home',
        builder: (_, _) =>  AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const SupplierHomeScreen())),
      ),

      // Supplier RFQ feed (open materials requests)
      GoRoute(path: '/supplier/rfq', builder: (_, _) =>  AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const RfqFeedPage()))),

      // Supplier RFQ detail / submit bid
      GoRoute(
        path: '/supplier/rfq/:id',
        builder: (_, state) =>
             AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: RfqDetailSupplier(requestId: state.pathParameters['id']!))),
      ),

      // Laboratory: reuse shared Requests inbox for now
      GoRoute(
        path: '/lab/inbox',
        builder: (_, _) =>  AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const RequestsInboxScreen())),
      ),
      GoRoute(
        path: '/lab/requests',
        builder: (_, _) =>  AuthGuard(fallbackRoute: '/auth', child: RoleGuard(child: const RequestsInboxScreen())),
      ),
    ],
  );
}