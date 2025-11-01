import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/providers.dart';
import '../../../../core/app_actions.dart';
import '../../../../data/models.dart';
import '../../../../features/auth/role_gate.dart' show showRoleSelectorSheet;

class RfqFeedPage extends ConsumerWidget {
  const RfqFeedPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final me = ref.watch(currentUserProvider);

    // If not signed in or not a Supplier, show a friendly note
    if (me == null || me.role != Role.supplier) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('RFQ Feed'),
          actions: appActions(
            context,
            ref,
            includeInbox: true,
            includeMap: true,
            includeChat: true,
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.store_mall_directory_outlined, size: 48),
                const SizedBox(height: 12),
                Text(
                  // Use existing generic inbox empty key if available
                  'inbox.empty'.tr(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Sign in as a Supplier (or switch role) to see open RFQs near you.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  icon: const Icon(Icons.switch_account),
                  onPressed: () => showRoleSelectorSheet(context, ref),
                  label: const Text('Switch role'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Show open MATERIALS requests (status: requested)
    final open = repo.requests
        .where((r) => r.type == RequestType.materials)
        .where((r) => r.status == RequestStatus.requested)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      appBar: AppBar(
        title: const Text('RFQ Feed'),
        actions: appActions(
          context,
          ref,
          includeInbox: true,
          includeMap: true,
          includeChat: true,
        ),
      ),
      body: open.isEmpty
          ? Center(child: Text('inbox.empty'.tr()))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: open.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final r = open[i];
                final created = DateFormat('MMM d, HH:mm').format(r.createdAt);

                final dentistMatches =
                    repo.users.where((u) => u.id == r.dentistId);
                final dentist =
                    dentistMatches.isEmpty ? '—' : dentistMatches.first.name;

                final items = r.items.isNotEmpty
                    ? r.items.map((e) => e.name).join(', ')
                    : '—';

                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.inventory_2_outlined),
                    title: Text(items),
                    subtitle: Text(
                      '${'Dentist'.tr()}: $dentist • $created • ${r.maxDistanceKm.toStringAsFixed(0)} km',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // Supplier bid page
                      context.push('/supplier/rfq/${r.id}');
                    },
                    onLongPress: () {
                      // Quick open shared request detail
                      final backTo = GoRouterState.of(context).uri.toString();
                      context.push('/request/${r.id}', extra: {'backTo': backTo});
                    },
                  ),
                );
              },
            ),
    );
  }
}