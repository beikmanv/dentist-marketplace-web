import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/providers.dart';
import 'features/home/home_screen.dart';

class RouterNotifier extends ChangeNotifier {
  RouterNotifier(this.ref) {
    ref.listen(currentUserProvider, (_, __) => notifyListeners());
  }
  final Ref ref;
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) => RouterNotifier(ref));

GoRouter buildRouter(WidgetRef ref) {
  return GoRouter(
    initialLocation: '/home',
    refreshListenable: ref.read(routerNotifierProvider),
    routes: [
      GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
      // Add more routes here: /request/new, /requests, /request/:id, /map/:id
    ],
    redirect: (context, state) {
      final user = ref.read(currentUserProvider);
      if (user == null) return '/home'; // RootApp guards auth; keep simple
      return null;
    },
  );
}

// ====== ROUTER ======

// add this near your providers
class RouterNotifier extends ChangeNotifier {
  RouterNotifier(this.ref) {
    // re-run redirect() whenever currentUserProvider changes
    ref.listen<User?>(currentUserProvider, (prev, next) {
      notifyListeners();
    });
  }
  final Ref ref;
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) => RouterNotifier(ref));

// update buildRouter to use the notifier
GoRouter buildRouter(WidgetRef ref) {
  final notifier = ref.read(routerNotifierProvider);
  return GoRouter(
    initialLocation: '/',
    refreshListenable: notifier, // <- replaces GoRouterRefreshStream
    routes: [
      GoRoute(path: '/', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
      GoRoute(path: '/request/new', builder: (_, __) => const NewRequestScreen()),
      GoRoute(path: '/requests', builder: (_, __) => const RequestsInboxScreen()),
      GoRoute(path: '/request/:id', builder: (_, s) => RequestDetailScreen(requestId: s.pathParameters['id']!)),
      GoRoute(path: '/map/:id', builder: (_, s) => MapScreen(requestId: s.pathParameters['id']!)),
    ],
    redirect: (context, state) {
      final user = ref.read(currentUserProvider);
      final loggingIn = state.fullPath == '/';
      if (user == null && !loggingIn) return '/';
      if (user != null && loggingIn) return '/home';
      return null;
    },
  );
}
