import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/providers.dart';
import '../features/home/home_screen.dart';
import '../features/requests/new_request_screen.dart';
import '../features/requests/request_inbox_screen.dart';
import '../features/requests/request_detail_screen.dart';
import '../features/map/map_screen.dart';

class RouterNotifier extends ChangeNotifier {
  RouterNotifier(this.ref) {
    // Rebuild router when the signed-in user changes
    ref.listen(currentUserProvider, (_, __) => notifyListeners());
  }
  final Ref ref;
}

final routerNotifierProvider =
Provider<RouterNotifier>((ref) => RouterNotifier(ref));

GoRouter buildRouter(WidgetRef ref) {
  final notifier = ref.read(routerNotifierProvider);
  return GoRouter(
    initialLocation: '/home',
    refreshListenable: notifier,
    routes: [
      GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
      GoRoute(path: '/request/new', builder: (_, __) => const NewRequestScreen()),
      GoRoute(path: '/requests', builder: (_, __) => const RequestsInboxScreen()),
      GoRoute(
        path: '/request/:id',
        builder: (_, s) => RequestDetailScreen(requestId: s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/map/:id',
        builder: (_, s) => MapScreen(requestId: s.pathParameters['id']!),
      ),
    ],
    redirect: (context, state) {
      // Keep simple for now; RootApp handles signed-in vs auth screen
      return null;
    },
  );
}
