import 'package:dental_marketplace_mvp/features/auth/widgets/guard.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthGuard extends ConsumerWidget {
  final String fallbackRoute;
  final Widget child;

  const AuthGuard({
    super.key,
    required this.fallbackRoute,
    required this.child,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userControllerProvider);
    final canActivateFuture = userAsync.when(
      data: (user) async => user != null,
      loading: () async => false,
      error: (_, _) async => false,
    );

    return Guard(
      canActivate: canActivateFuture,
      fallbackRoute: fallbackRoute,
      child: child,
    );
  }
}
