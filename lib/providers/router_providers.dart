import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_mvp/features/auth/auth_screen.dart';
import 'package:dental_marketplace_mvp/features/auth/role_gate.dart';
import 'package:dental_marketplace_mvp/features/chat/chat_dialog.dart';
import 'package:dental_marketplace_mvp/features/dentist/home/dentist_home_screen.dart';
import 'package:dental_marketplace_mvp/features/dentist/lab/pages/lab_directory.dart';
import 'package:dental_marketplace_mvp/features/dentist/lab/pages/lab_request_confirm.dart';
import 'package:dental_marketplace_mvp/features/dentist/materials/pages/materials_selection.dart';
import 'package:dental_marketplace_mvp/features/dentist/materials/pages/materials_confirm.dart';
import 'package:dental_marketplace_mvp/features/laboratory/laboratory_home_screen.dart';
import 'package:dental_marketplace_mvp/features/laboratory/profile/laboratory_profile_screen.dart';
import 'package:dental_marketplace_mvp/features/map/map_screen.dart';
import 'package:dental_marketplace_mvp/features/requests/request_board_screen.dart';
import 'package:dental_marketplace_mvp/features/requests/request_detail_screen.dart';
import 'package:dental_marketplace_mvp/features/requests/request_inbox_screen.dart';
import 'package:dental_marketplace_mvp/features/supplier/pages/rfq_detail_supplier.dart';
import 'package:dental_marketplace_mvp/features/supplier/pages/rfq_feed_page.dart';
import 'package:dental_marketplace_mvp/features/supplier/supplier_home_screen.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router_providers.g.dart';

final navigatorKey = GlobalKey<NavigatorState>();
GoRouter? _previousRouter;

@Riverpod(dependencies: [currentUser], keepAlive: true)
GoRouter router(Ref ref) {
  return _previousRouter = GoRouter(
    debugLogDiagnostics: true,
    initialLocation:
        _previousRouter?.routerDelegate.currentConfiguration.fullPath,
    navigatorKey: navigatorKey,
    routes: [
      // Auth
      GoRoute(
        name: "auth",
        path: '/auth',
        builder: (_, _) => const AuthScreen(),
      ),
      GoRoute(path: '/', builder: (_, _) => const RoleGate()),

      // Dentist
      GoRoute(
        name: "dentist::Home",
        path: '/dentist/home',
        builder: (_, _) => DentistHomeScreen(),
      ),

      // Dentist Materials (step 1 & step 2)
      GoRoute(
        name: "dentist::Materials::New",
        path: '/dentist/materials/new',
        builder: (_, _) => const MaterialsSelectionScreen(),
      ),
      GoRoute(
        name: "dentist::Materials::Confirm",
        path: '/dentist/materials/new/confirm',
        builder: (_, _) => const MaterialsConfirm(),
      ),

      // Dentist Labs
      GoRoute(
        name: "dentist::Labs",
        path: '/dentist/labs',
        builder: (context, state) => const LabDirectoryPage(),
      ),
      GoRoute(
        name: "dentist::Labs::Confirm",
        path: '/dentist/labs/:labId/confirm',
        builder: (context, state) =>
            LabRequestConfirmPage(labId: state.pathParameters['labId']!),
      ),

      // Requests
      GoRoute(
        name: "request::Detail",
        path: '/request/:requestKind/:id',
        builder: (_, state) => RequestDetailScreen(
          requestId: state.pathParameters['id']!,
          requestKind: state.pathParameters['requestKind']!,
        ),
      ),
      GoRoute(
        name: "request::List",
        path: '/requests',
        builder: (_, _) => const RequestsInboxScreen(),
      ),
      GoRoute(
        name: "request::Board",
        path: '/requests/board',
        builder: (_, _) => const RequestsBoardScreen(),
      ),
      GoRoute(
        name: "request::Chat",
        path: '/request/:requestKind/:requestId/chat/:recipientId',
        builder: (_, state) => ChatDialog(
          requestId: state.pathParameters['requestId']!,
          recipientId: state.pathParameters['recipientId']!,
          requestKind: state.pathParameters['requestKind']!,
        ),
      ),

      // Map
      GoRoute(name: "Map", path: '/map', builder: (_, _) => const MapScreen()),

      // Laboratory home
      GoRoute(
        name: "lab::Home",
        path: '/lab/home',
        builder: (_, _) => const LabHomeScreen(),
      ),
      GoRoute(
        name: "lab::Profile",
        path: '/lab/profile',
        builder: (_, _) => const LabProfileScreen(), // current lab profile
      ),
      GoRoute(
        name: "lab::QueriedProfile",
        path: '/lab/profile/:id',
        builder: (_, s) => LabProfileScreen(labId: s.pathParameters['id']),
      ),
      // Reuse shared Requests inbox for now
      GoRoute(
        name: "lab::Inbox",
        path: '/lab/inbox',
        builder: (_, _) => const RequestsInboxScreen(),
      ),
      GoRoute(
        name: "lab::Requests",
        path: '/lab/requests',
        builder: (_, _) => const RequestsInboxScreen(),
      ),

      // Supplier home
      GoRoute(
        name: "supplier::Home",
        path: '/supplier/home',
        builder: (_, _) => const SupplierHomeScreen(),
      ),

      // Supplier RFQ feed (open materials requests)
      GoRoute(
        name: "supplier::Feed",
        path: '/supplier/rfq',
        builder: (_, _) => const RfqFeedPage(),
      ),

      // Supplier RFQ detail / submit bid
      GoRoute(
        name: "supplier::Detail",
        path: '/supplier/rfq/:id',
        builder: (_, state) =>
            RfqDetailSupplier(requestId: state.pathParameters['id']!),
      ),
    ],
    redirect: (context, state) {
      final user = ref.read(currentUserProvider).value;

      if (user == null) return null;

      final forbiddenRoles = UserRole.values.where(
        (r) => r.name != user.role.name,
      );

      debugPrint(GoRouter.of(context).state.name);

      if (forbiddenRoles.any(
        (role) =>
            GoRouter.of(context).state.name != null &&
            GoRouter.of(context).state.name!.startsWith('${role.name}::'),
      )) {
        return '/${user.role.name}/home';
      }

      return null;
    },
  );
}
