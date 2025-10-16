import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../data/models.dart';
import 'package:go_router/go_router.dart';

class SupplierRfqFeedScreen extends ConsumerWidget {
  const SupplierRfqFeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reqs = ref.watch(requestsProvider)
        .where((r) => r.type == RequestType.materials && r.status == RequestStatus.requested)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('RFQ Feed')),
      body: ListView.separated(
        itemCount: reqs.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final r = reqs[i];
          return ListTile(
            leading: const Icon(Icons.description),
            title: Text('Materials: ${r.items.map((e) => e.name).join(', ')}'),
            subtitle: Text('Max distance: ${r.maxDistanceKm} km'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/supplier/rfq/${r.id}'),
          );
        },
      ),
    );
  }
}
