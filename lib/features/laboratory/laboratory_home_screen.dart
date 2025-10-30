// lib/features/laboratory/laboratory_home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';            // currentUserProvider, requestsProvider
import '../../data/models.dart';                 // RequestItem, RequestStatus, RequestType
import '../auth/role_gate.dart' show showRoleSelectorSheet;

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
        title: const Text('Laboratory'),
        actions: [
          IconButton(
            tooltip: 'Switch role',
            icon: const Icon(Icons.switch_account_outlined),
            onPressed: () => showRoleSelectorSheet(context, ref),
          ),
          IconButton(
            tooltip: 'My profile',
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push('/laboratory/profile'),
          ),
        ],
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
                  me != null ? 'Welcome, ${me.name}' : 'Not signed in',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),

                _BigCard(
                  icon: Icons.inbox_outlined,
                  title: 'Inbox',
                  subtitle:
                  pendingCount > 0 ? 'New requests: $pendingCount' : 'No new requests',
                  onTap: () => context.push('/laboratory/inbox'),
                ),
                const SizedBox(height: 12),

                _BigCard(
                  icon: Icons.view_kanban,
                  title: 'Requests board',
                  subtitle:
                  activeCount > 0 ? 'Active requests: $activeCount' : 'No active requests',
                  onTap: () => context.push('/laboratory/requests'),
                ),
                const SizedBox(height: 12),

                _BigCard(
                  icon: Icons.person_outline,
                  title: 'Profile',
                  subtitle: 'About, rating, sample work',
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