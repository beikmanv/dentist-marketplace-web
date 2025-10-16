import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../data/models.dart';

class MaterialOffersScreen extends ConsumerWidget {
  final String rfqId;
  const MaterialOffersScreen({super.key, required this.rfqId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bids = ref.watch(bidsForProvider(rfqId));
    return Scaffold(
      appBar: AppBar(title: const Text('Offers')),
      body: bids.isEmpty
          ? const Center(child: Text('Waiting for offers...'))
          : ListView.separated(
        itemCount: bids.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (_, i) {
          final Bid b = bids[i];
          return ListTile(
            leading: const Icon(Icons.store),
            title: Text('Supplier: ${b.supplierId}'),
            subtitle: Text('Price: ${b.price.toStringAsFixed(2)} • ETA: ${b.eta}'),
            trailing: ElevatedButton(
              onPressed: () {
                ref.read(repoProvider).acceptBid(rfqId, b.supplierId);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Offer accepted')),
                );
              },
              child: const Text('Accept'),
            ),
          );
        },
      ),
    );
  }
}
