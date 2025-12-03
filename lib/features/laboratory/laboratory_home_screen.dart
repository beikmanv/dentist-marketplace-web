import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';

class LabHomeScreen extends ConsumerWidget {
  const LabHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        final itemsAsync = ref.watch(receivedLabworkRequestsProvider);

        return itemsAsync.when(
          data: (items) {
            final pendingCount =
                items
                    ?.where(
                      (r) => r.status.name == LabworkStatus.requested.name,
                    )
                    .length ??
                0;
            final activeCount =
                items
                    ?.where(
                      (r) => ![
                        LabworkStatus.rejected.name,
                        LabworkStatus.requested.name,
                        LabworkStatus.delivered.name,
                      ].contains(r.status.name),
                    )
                    .length ??
                0;

            return Scaffold(
              appBar: AppBar(
                title: Text('lab.home.title'.tr()),
                actions: appActions(
                  context,
                  ref,
                  includeInbox: true,
                  includeMap: true,
                  includeChat: true,
                ),
              ),
              body: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'role.welcome'.tr(namedArgs: {'name': u.name}),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 16),

                        BigCard(
                          icon: Icons.inbox_outlined,
                          title: 'lab.home.inbox.title'.tr(),
                          subtitle: pendingCount > 0
                              ? pendingCount == 1
                                    ? 'lab.home.inbox.oneNew'.tr()
                                    : 'lab.home.inbox.manyNew'.tr(
                                        namedArgs: {'count': pendingCount.toString()},
                                      )
                              : 'lab.home.inbox.empty'.tr(),
                          onTap: () =>
                              context.push('/${UserRole.lab.name}/requests'),
                        ),
                        const SizedBox(height: 12),

                        BigCard(
                          icon: Icons.view_kanban,
                          title: 'lab.home.board.title'.tr(),
                          subtitle: activeCount > 0
                              ? activeCount == 1
                                    ? 'lab.home.board.oneActive'.tr()
                                    : 'lab.home.board.manyActive'.tr(
                                        namedArgs: {'count': activeCount.toString()},
                                      )
                              : 'lab.home.board.empty'.tr(),
                          onTap: () => context.push('/requests/board'),
                        ),
                        const SizedBox(height: 12),

                        BigCard(
                          icon: Icons.person_outline,
                          title: 'lab.home.profile.title'.tr(),
                          subtitle: 'lab.home.profile.subtitle'.tr(),
                          onTap: () =>
                              context.push('/${UserRole.lab.name}/profile'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, st) => Scaffold(body: Center(child: Text('common.error'.tr()))),
        );
      },
      onUnAuthenticated: () => SignInPrompt(title: 'lab.home.title'.tr()),
    );
  }
}

class BigCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const BigCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(icon, color: theme.colorScheme.onPrimaryContainer),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
