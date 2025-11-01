import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/providers.dart';
import '../../../../core/app_actions.dart';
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
  void dispose() {
    priceCtrl.dispose();
    etaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(repoProvider);
    final me = ref.watch(currentUserProvider);

    // Guard: must be signed in
    if (me == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text('detail.bids'.tr()),
          actions: appActions(context, ref, includeInbox: true, includeMap: true, includeChat: true),
        ),
        body: const Center(child: Text('Please sign in to submit an offer')),
      );
    }

    final matches = repo.requests.where((r) => r.id == widget.requestId);
    if (matches.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text('detail.bids'.tr()),
          actions: appActions(context, ref, includeInbox: true, includeMap: true, includeChat: true),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final r = matches.first;

    final items = r.items.isNotEmpty ? r.items.map((e) => e.name).join(', ') : '—';
    final created = DateFormat('MMM d, HH:mm').format(r.createdAt);

    final bids = repo.bidsFor(r.id)..sort((a, b) => a.price.compareTo(b.price));
    final myBid = bids.where((b) => b.supplierId == me.id).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('detail.bids'.tr()), // keep concise & translated
        actions: appActions(context, ref, includeInbox: true, includeMap: true, includeChat: true),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: Text(items),
            subtitle: Text('Radius ${r.maxDistanceKm.toStringAsFixed(0)} km • $created'),
            trailing: IconButton(
              tooltip: 'Open shared detail',
              icon: const Icon(Icons.open_in_new),
              onPressed: () {
                final backTo = GoRouterState.of(context).uri.toString();
                context.push('/request/${r.id}', extra: {'backTo': backTo});
              },
            ),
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
                  decoration: InputDecoration(
                    labelText: 'bid.price'.tr(),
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
                  decoration: InputDecoration(labelText: 'bid.eta'.tr()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.send),
            label: Text('action.send'.tr()),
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
                SnackBar(content: Text('snack.bidSent'.tr())),
              );

              // Optional: go to shared detail
              final backTo = GoRouterState.of(context).uri.toString();
              context.push('/request/${r.id}', extra: {'backTo': backTo});
            },
          ),
          const SizedBox(height: 24),

          Text('detail.bids'.tr(), style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final b in bids)
            Card(
              child: ListTile(
                leading: const Icon(Icons.local_shipping_outlined),
                title: Text('£${b.price.toStringAsFixed(2)} • ${'bid.eta'.tr()} ${b.eta}'),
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