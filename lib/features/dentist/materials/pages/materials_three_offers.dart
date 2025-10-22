import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/providers.dart';           // repoProvider, currentUserProvider
import '../../../../data/models.dart' as domain;    // RequestItem, Bid, etc.

// ----------------------------------------------------------------------------
// Dentist → Materials → Offers
// ----------------------------------------------------------------------------

class MaterialOffersScreen extends ConsumerWidget {
  const MaterialOffersScreen({super.key, required this.rfqId});
  final String rfqId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final me   = ref.watch(currentUserProvider);

    // Try to read the request + bids from the repo; fall back to safe placeholders
    final request = _safeGetRequest(repo, rfqId);
    final bids    = _safeGetBids(repo, rfqId);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () {
            if (context.canPop()) {
              context.pop();        // go_router pop
            } else {
              context.go('/');      // fallback to your home route
            }
          },
        ),
        title: Text(
          tr('materials.offers.title', args: ['#${rfqId.substring(0, 6)}']),
        ),
      ),
      body: bids.isEmpty
          ? _EmptyOffers(onRefresh: () {
              // Hook for later — refresh Firestore or trigger fetch in repo
            })
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              itemBuilder: (_, i) {
                final b = bids[i];
                return _BidTile(
                  bid: b,
                  onAccept: () {
                    final ok = _tryAccept(repo, rfqId, b.id);
                    if (ok) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(tr('materials.offers.accepted'))),
                      );
                      context.go('/request/$rfqId');
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(tr('materials.offers.mock'))),
                      );
                    }
                  },
                );
              },
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemCount: bids.length,
            ),

      // Bottom bar shows quick meta about the request (materials, radius) if available
      bottomNavigationBar: (request == null)
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.person, size: 18),
                      label: Text(me?.name ?? tr('common.you')),
                    ),
                    Chip(
                      avatar: const Icon(Icons.flag, size: 18),
                      label: Text(request.status.name), // requested/accepted/completed
                    ),
                    Chip(
                      avatar: const Icon(Icons.place, size: 18),
                      label: Text(
                        tr(
                          'materials.offers.radius',
                          args: [request.maxDistanceKm.toStringAsFixed(0)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  // ------- helpers (defensive for the current mock repo) ---------------------

  domain.MaterialsRequest? _safeGetRequest(dynamic repo, String id) {
    try {
      // If you have a method: repo.requestById(id)
      if (repo.requestById != null) {
        return repo.requestById(id) as domain.MaterialsRequest?;
      }
    } catch (_) {}
    try {
      // Many mock repos expose a List<MaterialsRequest> requests;
      final list = (repo.requests as List).cast<domain.MaterialsRequest>();
      return list.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  List<domain.Bid> _safeGetBids(dynamic repo, String id) {
    try {
      if (repo.bidsForRequest != null) {
        return (repo.bidsForRequest(id) as List).cast<domain.Bid>();
      }
    } catch (_) {}
    // Fallback demo data — NOTE: includes required requestId
    return <domain.Bid>[
      domain.Bid(
        id: 'b1',
        requestId: id,
        supplierId: 's1',
        price: 39.90,
        eta: '1h 30m',
        createdAt: DateTime.now(),
      ),
      domain.Bid(
        id: 'b2',
        requestId: id,
        supplierId: 's2',
        price: 42.50,
        eta: '2h 00m',
        createdAt: DateTime.now().subtract(const Duration(minutes: 3)),
      ),
    ];
  }

  bool _tryAccept(dynamic repo, String requestId, String bidId) {
    // Try both common signatures defensively
    try {
      // Named params style
      // ignore: unnecessary_null_comparison
      if (repo.acceptBid != null) {
        repo.acceptBid(requestId: requestId, bidId: bidId);
        return true;
      }
    } catch (_) {}
    try {
      // Positional style (requestId, supplierId OR bidId)
      repo.acceptBid(requestId, bidId);
      return true;
    } catch (_) {}
    return false;
  }
}

class _BidTile extends StatelessWidget {
  const _BidTile({required this.bid, required this.onAccept});
  final domain.Bid bid;
  final VoidCallback onAccept;

  @override
  Widget build(BuildContext context) {
    final priceText = '£${bid.price.toStringAsFixed(2)}';

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        leading: const CircleAvatar(
          radius: 22,
          child: Icon(Icons.local_shipping),
        ),
        title: Text(
          tr(
            'materials.offers.supplierName',
            args: ['Supplier ${bid.supplierId.toUpperCase()}'],
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text('$priceText • ETA ${bid.eta}'),
        ),
        trailing: FilledButton(
          onPressed: onAccept,
          child: Text(tr('materials.offers.accept')),
        ),
      ),
    );
  }
}

class _EmptyOffers extends StatelessWidget {
  const _EmptyOffers({required this.onRefresh});
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.inbox_outlined, size: 56, color: Colors.grey),
        const SizedBox(height: 8),
        Text(
          tr('materials.offers.waiting'),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          icon: const Icon(Icons.refresh),
          onPressed: onRefresh,
          label: Text(tr('common.refresh')),
        ),
      ]),
    );
  }
}