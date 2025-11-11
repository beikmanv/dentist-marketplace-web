import 'package:dental_marketplace_mvp/core/i18n.dart';
import 'package:dental_marketplace_mvp/core/providers.dart';
import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/bid_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class BidsTab extends ConsumerWidget {
  const BidsTab({super.key, required this.r});
  final RequestItem r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final authUserAsync = ref.watch(authControllerProvider);

    return authUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return const SizedBox.shrink(); // or a gentle sign-in prompt
        }

        final isDentist = currentUser.role == Role.dentist;
        final acceptedUserName = r.acceptedSupplierId != null
            ? repo.getUserNameById(r.acceptedSupplierId!)
            : "-";
        // Watch bids for the current item
        final bids = ref.watch(bidsProvider(r));

        return bids.when(
          data: (bids) {
            DateFormat dateTimeFormat = DateFormat.yMMMMEEEEd(
              Localizations.localeOf(context).toString(),
            );

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    Text(
                      t('detail.bids'),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 8),
                    if (r.acceptedSupplierId != null)
                      Chip(
                        label: Text(
                          '${t('detail.accepted')}: $acceptedUserName',
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (bids.isEmpty)
                  const Text('Henüz teklif yok. (No bids yet.)'),
                for (final b in bids)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.local_shipping),
                      title: Text(repo.getUserNameById(b.bidderId) ?? "-"),
                      subtitle: Text(
                        '£${b.price.toStringAsFixed(2)} • Delivered by ${dateTimeFormat.format(b.deliveredBy.toLocal())} • ${dateTimeFormat.format(b.createdAt.toLocal())}}',
                      ),
                      trailing: isDentist && r.acceptedSupplierId == null
                          ? FilledButton(
                              onPressed: () {
                                // Reuse existing repo API that accepts by bidder id
                                repo.acceptBid(r.id, b.bidderId);
                                ref.invalidate(requestsProvider);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Teklif kabul edildi. (Bid accepted.)',
                                    ),
                                  ),
                                );
                              },
                              child: Text(t('action.accept')),
                            )
                          : (r.acceptedSupplierId == b.bidderId
                                ? const Icon(
                                    Icons.verified,
                                    color: Colors.green,
                                  )
                                : const SizedBox.shrink()),
                    ),
                  ),
                if (currentUser.role == Role.supplier &&
                    r.type == RequestType.materials &&
                    r.status == RequestStatus.requested &&
                    r.acceptedSupplierId == null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: _BidComposer(
                      requestId: r.id,
                      supplierId: currentUser.id,
                    ),
                  ),
              ],
            );
          },
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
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
    return Row(
      children: [
        SizedBox(
          width: 160,
          child: TextField(
            controller: priceCtrl,
            decoration: InputDecoration(
              prefixText: '£',
              labelText: t('bid.price'),
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 140,
          child: TextField(
            controller: etaCtrl,
            decoration: InputDecoration(labelText: t('bid.eta')),
          ),
        ),
        const SizedBox(width: 8),
        FilledButton(
          onPressed: () {
            final price = double.tryParse(priceCtrl.text);
            if (price == null) return;
            ref
                .read(repoProvider)
                .addBid(
                  requestId: widget.requestId,
                  supplierId: widget.supplierId,
                  price: price,
                  eta: etaCtrl.text,
                );
            priceCtrl.clear();
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(t('snack.bidSent'))));
            setState(() {});
          },
          child: Text(t('action.send')),
        ),
      ],
    );
  }
}
