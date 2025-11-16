import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RoleGuard extends ConsumerWidget {
  final Widget child;

  const RoleGuard({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userControllerProvider);

    final canActivateFuture = userAsync.when(
      data: (user) async {
        if (user == null) return false;

        final forbiddenRoles = UserRole.values;
        forbiddenRoles.remove(user.role);

        if (forbiddenRoles.any(
          (role) => GoRouterState.of(
            context,
          ).matchedLocation.startsWith('/$role/') ||  GoRouterState.of(
            context,
          ).matchedLocation == ('/$role')
        )) {
          return '/${user.role}';
        }

        return true;
      },
      loading: () async => false,
      error: (_, _) async => false,
    );

    return FutureBuilder(
      future: canActivateFuture,
      builder: (_, result) {
        if (!result.hasData || result.hasError) {
          return Container();
        }
        final Object canActivate = result.data!;

        if (canActivate == true) {
          return child;
        }

        context.pushReplacement(canActivate.toString());
        return Container();
      },
    );
  }
}
