import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/providers.dart';
import '../../../../data/models.dart';

class RfqDetailSupplier extends ConsumerStatefulWidget {
  const RfqDetailSupplier({super.key, required this.requestId});
  final String requestId;

  @override
  ConsumerState<RfqDetailSupplier> createState() => _RfqDetailSupplierState();
}

class _RfqDetailSupplierState extends ConsumerState<RfqDetailSupplier> {
  final priceCtrl = TextEditingController();
  final etaCtrl = TextEditingController(text: '2h');

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(repoProvider);
    final me = ref.watch(currentUserProvider)!;

    final matches = repo.requests.where((r) => r.id == widget.requestId);
    if (matches.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final r = matches.first;

    final items = r.items.isNotEmpty ? r.items.map((e) => e.name).join(', ') : '—';
    final created = DateFormat('MMM d, HH:mm').format(r.createdAt);

    final bids = repo.bidsFor(r.id)..sort((a, b) => a.price.compareTo(b.price));
    final myBid = bids.where((b) => b.supplierId == me.id).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Submit Offer'),
        actions: [
          IconButton(
            tooltip: 'Open shared detail',
            icon: const Icon(Icons.open_in_new),
            onPressed: () {
              final backTo = GoRouterState.of(context).uri.toString();
              context.push('/request/${r.id}', extra: {'backTo': backTo});
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: Text(items),
            subtitle: Text('Radius ${r.maxDistanceKm.toStringAsFixed(0)} km • $created'),
          ),
          const Divider(height: 24),

          if (myBid.isNotEmpty)
            Card(
              child: ListTile(
                leading: const Icon(Icons.verified_outlined),
                title: Text('Your current bid: £${myBid.first.price.toStringAsFixed(2)}'),
                subtitle: Text('ETA ${myBid.first.eta}'),
              ),
            ),

          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: priceCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Price',
                    prefixText: '£',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 140,
                child: TextField(
                  controller: etaCtrl,
                  decoration: const InputDecoration(labelText: 'ETA'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.send),
            label: const Text('Submit Offer'),
            onPressed: () {
              final price = double.tryParse(priceCtrl.text);
              if (price == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Enter a valid price')),
                );
                return;
              }
              repo.addBid(
                requestId: r.id,
                supplierId: me.id,
                price: price,
                eta: etaCtrl.text,
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Offer submitted')),
              );
              // Optional: go to shared detail
              final backTo = GoRouterState.of(context).uri.toString();
              context.push('/request/${r.id}', extra: {'backTo': backTo});
            },
          ),
          const SizedBox(height: 24),

          Text('All offers for this request', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final b in bids)
            Card(
              child: ListTile(
                leading: const Icon(Icons.local_shipping_outlined),
                title: Text('£${b.price.toStringAsFixed(2)} • ETA ${b.eta}'),
                subtitle: Text(b.supplierId == me.id ? 'You' : b.supplierId),
                trailing: (r.acceptedSupplierId == b.supplierId)
                    ? const Icon(Icons.verified, color: Colors.green)
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}