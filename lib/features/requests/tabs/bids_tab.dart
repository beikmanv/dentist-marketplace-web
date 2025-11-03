import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/i18n.dart';
import '../../../core/providers.dart';
import '../../../data/models.dart';

class BidsTab extends ConsumerWidget {
  const BidsTab({super.key, required this.r});
  final RequestItem r;

  String _supplierName(WidgetRef ref, String id) {
    final repo = ref.read(repoProvider);
    final m = repo.users.where((u) => u.id == id);
    return m.isEmpty ? '—' : m.first.name;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (r.type != RequestType.materials) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Direct laboratory request. No bids for labwork.'),
      );
    }
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider);
    if (user == null) {
      return const Center(child: Text('Sign in to view bids'));
    }
    final isDentist = user.role == Role.dentist;

    final bids = repo.bidsFor(r.id)..sort((a, b) => a.price.compareTo(b.price));
    final accepted = r.acceptedSupplierId;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(children: [
          Text(t('detail.bids'), style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(width: 8),
          if (accepted != null) Chip(label: Text('${t('detail.accepted')}: ${_supplierName(ref, accepted)}')),
        ]),
        const SizedBox(height: 8),
        if (bids.isEmpty) const Text('Henüz teklif yok. (No bids yet.)'),
        for (final b in bids)
          Card(
            child: ListTile(
              leading: const Icon(Icons.local_shipping),
              title: Text(_supplierName(ref, b.supplierId)),
              subtitle: Text('£${b.price.toStringAsFixed(2)} • ETA ${b.eta} • ${DateFormat('HH:mm').format(b.createdAt)}'),
              trailing: isDentist && r.acceptedSupplierId == null
                  ? FilledButton(
                onPressed: () {
                  repo.acceptBid(r.id, b.supplierId);
                  ref.invalidate(requestsProvider);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Teklif kabul edildi. (Bid accepted.)')));
                },
                child: Text(t('action.accept')),
              )
                  : (r.acceptedSupplierId == b.supplierId
                  ? const Icon(Icons.verified, color: Colors.green)
                  : const SizedBox.shrink()),
            ),
          ),
        if (user.role == Role.supplier &&
            r.type == RequestType.materials &&
            r.status == RequestStatus.requested &&
            r.acceptedSupplierId == null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: _BidComposer(requestId: r.id, supplierId: user.id),
          ),
      ],
    );
  }
}

class _BidComposer extends ConsumerStatefulWidget {
  const _BidComposer({required this.requestId, required this.supplierId});
  final String requestId;
  final String supplierId;

  @override
  ConsumerState<_BidComposer> createState() => _BidComposerState();
}

class _BidComposerState extends ConsumerState<_BidComposer> {
  final priceCtrl = TextEditingController();
  final etaCtrl = TextEditingController(text: '2h');

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      SizedBox(
        width: 160,
        child: TextField(
          controller: priceCtrl,
          decoration: InputDecoration(prefixText: '£', labelText: t('bid.price')),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
      ),
      const SizedBox(width: 8),
      SizedBox(width: 140, child: TextField(controller: etaCtrl, decoration: InputDecoration(labelText: t('bid.eta')))),
      const SizedBox(width: 8),
      FilledButton(
        onPressed: () {
          final price = double.tryParse(priceCtrl.text);
          if (price == null) return;
          ref.read(repoProvider).addBid(
            requestId: widget.requestId,
            supplierId: widget.supplierId,
            price: price,
            eta: etaCtrl.text,
          );
          priceCtrl.clear();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('snack.bidSent'))));
          setState(() {});
        },
        child: Text(t('action.send')),
      ),
    ]);
  }
}