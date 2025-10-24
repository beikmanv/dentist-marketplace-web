import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/providers.dart';
import '../../../../data/models.dart';

class RfqFeedPage extends ConsumerWidget {
  const RfqFeedPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final me = ref.watch(currentUserProvider)!;

    // Show open MATERIALS requests (status: requested)
    final open = repo.requests
        .where((r) => r.type == RequestType.materials)
        .where((r) => r.status == RequestStatus.requested)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      appBar: AppBar(title: const Text('RFQ Feed')),
      body: open.isEmpty
          ? const Center(child: Text('No open requests yet'))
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
              subtitle: Text('By $dentist • $created • ${r.maxDistanceKm.toStringAsFixed(0)} km'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Supplier can either go to a supplier-focused bid page or the shared detail.
                // Here we go to supplier bid page:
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