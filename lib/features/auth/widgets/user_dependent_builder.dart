import 'package:dental_marketplace_models/models/user.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserDependentBuilder extends ConsumerWidget {
  final String userId;
  final Widget Function(User user) onUserFound;
  final Widget Function()? onUserNotFound;

  const UserDependentBuilder({
    super.key,
    required this.userId,
    required this.onUserFound,
    this.onUserNotFound,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userByIdProvider(userId));

    return userAsync.when(
      data: (user) {
        if (user == null) {
          if (onUserNotFound != null) {
            return onUserNotFound!();
          }
          return SizedBox.shrink();
        }

        return onUserFound(user);
      },
      error: (_,_) => const SizedBox.shrink(),
      loading: () => const SizedBox.shrink(),
    );
  }
}
