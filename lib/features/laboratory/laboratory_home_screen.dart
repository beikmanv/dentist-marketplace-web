// lib/features/laboratory/laboratory_home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';            // currentUserProvider, requestsProvider
import '../../data/models.dart';                 // RequestItem, RequestStatus, RequestType
import '../../core/app_actions.dart';
import 'package:easy_localization/easy_localization.dart';

class LabHomeScreen extends ConsumerWidget {
  const LabHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me  = ref.watch(currentUserProvider);
    final all = ref.watch(requestsProvider);

    // Lab-relevant requests: targeted to me or already accepted by me
    final myLabRequests = (me == null)
        ? <RequestItem>[]
        : all.where((r) =>
    r.type == RequestType.labwork &&
        (r.targetId == me.id || r.acceptedSupplierId == me.id),
    ).toList();

    final pendingCount = myLabRequests
        .where((r) => r.status == RequestStatus.requested)
        .length;
    final activeCount = myLabRequests
        .where((r) => r.status == RequestStatus.accepted)
        .length;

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
                  me != null
                      ? 'lab.home.welcome'.tr(namedArgs: {'name': me.name})
                      : 'lab.home.notSignedIn'.tr(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),

                _BigCard(
                  icon: Icons.inbox_outlined,
                  title: 'lab.home.inbox.title'.tr(),
                  subtitle: pendingCount > 0
                      ? 'lab.home.inbox.new'.tr(namedArgs: {'count': pendingCount.toString()})
                      : 'lab.home.inbox.empty'.tr(),
                  onTap: () => context.push('/requests?lab=1'),
                ),
                const SizedBox(height: 12),

                _BigCard(
                  icon: Icons.view_kanban,
                  title: 'lab.home.board.title'.tr(),
                  subtitle: activeCount > 0
                      ? 'lab.home.board.active'.tr(namedArgs: {'count': activeCount.toString()})
                      : 'lab.home.board.empty'.tr(),
                  onTap: () => context.push('/requests/board'),
                ),
                const SizedBox(height: 12),

                _BigCard(
                  icon: Icons.person_outline,
                  title: 'lab.home.profile.title'.tr(),
                  subtitle: 'lab.home.profile.subtitle'.tr(),
                  onTap: () => context.push('/laboratory/profile'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BigCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _BigCard({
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
                child: Icon(
                  icon,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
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