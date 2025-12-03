import 'package:dental_marketplace_models/models/user.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthDependentBuilder extends ConsumerWidget {
  final Widget Function(User user) onAuthenticated;
  final Widget Function()? onUnAuthenticated;

  const AuthDependentBuilder({
    super.key,
    required this.onAuthenticated,
    this.onUnAuthenticated,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserAsync = ref.watch(currentUserProvider);

    return currentUserAsync.when(
      data: (user) {
        if (user == null) {
          if (onUnAuthenticated != null) {
            return onUnAuthenticated!();
          }
          return const Scaffold(body: SizedBox.shrink());
        }

        return onAuthenticated(user);
      },
      error: (_, _) => const Scaffold(body: SizedBox.shrink()),
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}
