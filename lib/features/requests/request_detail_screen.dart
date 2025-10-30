import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

import '../../core/i18n.dart';        // t('...')
import '../../core/providers.dart';   // repoProvider, currentUserProvider, requestsProvider
import '../../data/models.dart';
import '../chat/chat_dialog.dart';
import '../map/map_screen.dart';

String labelFor(LabCaseStage s) {
  switch (s) {
    case LabCaseStage.pickup:
      return 'Pickup';
    case LabCaseStage.inDesign:
      return 'In Design';
    case LabCaseStage.ready:
      return 'Ready';
    case LabCaseStage.delivered:
      return 'Delivered';
    default:
      return 'Unknown';
  }
}

class RequestDetailScreen extends ConsumerWidget {
  final String requestId;
  const RequestDetailScreen({super.key, required this.requestId});

  // Simple mock min price table by material name
  double _minPriceForItems(List<MaterialItem> items) {
    final table = <String, double>{
      'Composite Resin A2': 30,
      'Alginate Powder': 10,
      'Impression Trays': 15,
      'Zirconia Block 98mm': 80,
      'Etching Gel 37%': 8,
    };
    double sum = 0;
    for (final m in items) {
      sum += table[m.name] ?? 0;
    }
    return sum;
  }

  String _statusLabel(RequestStatus s) => switch (s) {
    RequestStatus.requested => t('status.requested'),
    RequestStatus.accepted => t('status.accepted'),
    RequestStatus.completed => t('status.completed'),
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final isLab = user.role == Role.lab;

    final extra = GoRouterState.of(context).extra;
    final String? backTo = (extra is Map && extra['backTo'] is String)
        ? extra['backTo'] as String
        : null;

    // ✅ SAFER lookup: avoid firstWhere crash when data hasn't arrived yet
    final matches = repo.requests.where((e) => e.id == requestId);
    if (matches.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final r = matches.first;
    final isMaterials = r.type == RequestType.materials;

    // ✅ Safe dentist name
    final dentistMatch = repo.users.where((u) => u.id == r.dentistId);
    final dentistName = dentistMatch.isEmpty ? '—' : dentistMatch.first.name;

    // ✅ Helper for supplier names
    String supplierNameById(String id) {
      final m = repo.users.where((u) => u.id == id);
      return m.isEmpty ? '—' : m.first.name;
    }

    final bids = repo.bidsFor(requestId)..sort((a, b) => a.price.compareTo(b.price));
    final isDentist = user.role == Role.dentist;
    final accepted = r.acceptedSupplierId;
    final acceptedBid =
    accepted == null ? null : bids.where((b) => b.supplierId == accepted).toList();

    final minPrice = _minPriceForItems(r.items);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Back',
            onPressed: () {
              final router = GoRouter.of(context);
              if (router.canPop()) {
                router.pop();
              } else if (backTo != null && backTo.isNotEmpty) {
                router.go(backTo);
              } else {
                router.go('/dentist/home');
              }
            },
          ),
          title: Text('${t('detail.title.prefix')}${r.id.substring(0, 6)}'),
          actions: [
            IconButton(
              tooltip: 'Inbox',
              icon: const Icon(Icons.inbox_outlined),
              onPressed: () {
                final backTo = GoRouterState.of(context).uri.toString();
                context.push('/requests?mine=1', extra: {'backTo': backTo});
              },
            ),
            IconButton(
              tooltip: 'Map',
              icon: const Icon(Icons.map),
              onPressed: () => context.push('/map'),
            ),
            IconButton(
              tooltip: 'Chat',
              icon: const Icon(Icons.chat),
              onPressed: () => context.push('/chat/${r.id}'),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Detaylar (Details)'),
              Tab(text: 'Teklifler (Bids)'),
              Tab(text: 'Dosyalar (Files)'),
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(children: [
              FilledButton.tonal(
                onPressed: () => context.push('/map/${r.id}'),
                child: Text(t('action.map')),
              ),
              const SizedBox(width: 8),
              FilledButton.tonal(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => ChatDialog(requestId: r.id),
                ),
                child: Text(t('action.chat')),
              ),
              const Spacer(),
              if (isDentist && r.status == RequestStatus.accepted)
                FilledButton(
                  onPressed: () {
                    repo.completeRequest(r.id);
                    ref.invalidate(requestsProvider);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(t('action.completed'))),
                    );
                  },
                  child: Text(t('action.markCompleted')),
                ),
              if (isLab && r.type == RequestType.labwork)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (r.status == RequestStatus.requested && r.targetId == user.id)
                      FilledButton(
                        onPressed: () {
                          repo.acceptLabRequest(r.id);
                          ref.invalidate(requestsProvider);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Request accepted.')),
                          );
                        },
                        child: const Text('Accept'),
                      ),
                    if (r.status == RequestStatus.requested && r.targetId == user.id)
                      const SizedBox(width: 8),
                    if (r.status == RequestStatus.requested && r.targetId == user.id)
                      FilledButton.tonal(
                        onPressed: () {
                          repo.declineLabRequest(r.id);
                          ref.invalidate(requestsProvider);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Request declined.')),
                          );
                        },
                        child: const Text('Decline'),
                      ),
                  ],
                ),
            ]),
          ),
        ),
        body: TabBarView(
          children: [
            // ---------- TAB 1: DETAILS ----------
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _InfoBadge(
                      icon: Icons.person,
                      label: t('detail.dentist'),
                      value: dentistName,
                    ),
                    _InfoBadge(
                      icon: Icons.flag,
                      label: 'Durum (Status)',
                      value: _statusLabel(r.status),
                    ),
                    _InfoBadge(
                      icon: Icons.place,
                      label: t('detail.radius'),
                      value: '${r.maxDistanceKm.toStringAsFixed(0)} km',
                    ),
                  ],
                ),
                if (r.note != null && r.note!.trim().isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Note from Dentist',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      r.note!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Text(
                  t('detail.materials'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: r.items.map((e) => Chip(label: Text(e.name))).toList(),
                ),
                if (isLab && r.type == RequestType.labwork && r.status == RequestStatus.accepted && r.acceptedSupplierId == user.id) ...[
                  const SizedBox(height: 16),
                  Text('Case progress', style: Theme.of(context).textTheme.labelMedium),
                  const SizedBox(height: 6),
                  Builder(builder: (context) {
                    final stage = ref.watch(labCaseStageProvider(r.id));
                    final label = labelFor(stage);

                    LabCaseStage? nextStage() {
                      switch (stage) {
                        case LabCaseStage.pickup:
                          return LabCaseStage.inDesign;
                        case LabCaseStage.inDesign:
                          return LabCaseStage.ready;
                        case LabCaseStage.ready:
                          return LabCaseStage.delivered;
                        case LabCaseStage.delivered:
                          return null;
                      }
                    }

                    return Row(
                      children: [
                        Chip(label: Text('Current: ' + label)),
                        const SizedBox(width: 8),
                        if (nextStage() != null)
                          FilledButton(
                            onPressed: () {
                              final ns = nextStage();
                              if (ns != null) {
                                repo.updateLabCaseStage(r.id, ns);
                                ref.invalidate(labCaseStageProvider(r.id));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Stage → ' + labelFor(ns))),
                                );
                              }
                            },
                            child: const Text('Advance'),
                          ),
                      ],
                    );
                  }),
                ],
              ],
            ),

            // ---------- TAB 2: BIDS ----------
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (!isMaterials)
                  const Text('Direct laboratory request. No bids for labwork.'),
                if (isMaterials) ...[
                  Row(children: [
                    Text(
                      t('detail.bids'),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 8),
                    if (accepted != null)
                      Chip(
                        label: Text(
                          '${t('detail.accepted')}: ${supplierNameById(accepted)}',
                        ),
                      ),
                  ]),
                  const SizedBox(height: 8),
                  if (bids.isEmpty)
                    const Text('Henüz teklif yok. (No bids yet.)'),
                  for (final b in bids)
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.local_shipping),
                        title: Text(supplierNameById(b.supplierId)),
                        subtitle: Text(
                          '£${b.price.toStringAsFixed(2)} • ETA ${b.eta} • ${DateFormat('HH:mm').format(b.createdAt)}',
                        ),
                        trailing: isDentist && r.acceptedSupplierId == null
                            ? FilledButton(
                          onPressed: () {
                            repo.acceptBid(r.id, b.supplierId);
                            ref.invalidate(requestsProvider);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Teklif kabul edildi. (Bid accepted.)'),
                              ),
                            );
                          },
                          child: Text(t('action.accept')),
                        )
                            : (r.acceptedSupplierId == b.supplierId
                            ? const Icon(Icons.verified, color: Colors.green)
                            : const SizedBox.shrink()),
                      ),
                    ),
                  if (!isDentist &&
                      isMaterials &&
                      r.status == RequestStatus.requested)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: _BidComposer(
                        requestId: r.id,
                        supplierId: ref.read(currentUserProvider)!.id,
                        minPrice: minPrice,
                      ),
                    ),
                  if (acceptedBid != null && acceptedBid.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        'Kabul edilen teklif: £${acceptedBid.first.price.toStringAsFixed(2)} (ETA ${acceptedBid.first.eta}) (Accepted bid)',
                      ),
                    ),
                  const SizedBox(height: 12),
                  if (minPrice > 0)
                    Text(
                      'Asgari toplam fiyat: £${minPrice.toStringAsFixed(2)} (Minimum total price)',
                      style: const TextStyle(color: Colors.black54),
                    ),
                ],
              ],
            ),

            // ---------- TAB 3: FILES (placeholder) ----------
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Dosyalar (Files)',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.upload_file),
                    title: const Text('Dosya yükleme (Upload) — Demo'),
                    subtitle: const Text(
                      'Gerçek sürümde: STL/PLY/DICOM yükleme, önizleme, sürümleme. (In full version: upload & preview)',
                    ),
                    trailing: FilledButton.tonal(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                            Text('Demo: Yükleme kapalı. (Upload disabled in demo.)'),
                          ),
                        );
                      },
                      child: const Text('Yükle (Upload)'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable info badge
class _InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoBadge({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text('$label: $value'),
    );
  }
}

// Bid composer
class _BidComposer extends ConsumerStatefulWidget {
  final String requestId;
  final String supplierId;
  final double minPrice;
  const _BidComposer({
    required this.requestId,
    required this.supplierId,
    required this.minPrice,
  });

  @override
  ConsumerState<_BidComposer> createState() => _BidComposerState();
}

class _BidComposerState extends ConsumerState<_BidComposer> {
  final priceCtrl = TextEditingController();
  final etaCtrl = TextEditingController(text: '2h');

  @override
  Widget build(BuildContext context) {
    final minPrice = widget.minPrice;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (minPrice > 0)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              'Asgari toplam fiyat: £${minPrice.toStringAsFixed(2)} (Minimum total price)',
              style: const TextStyle(color: Colors.black54),
            ),
          ),
        Row(
          children: [
            SizedBox(
              width: 160,
              child: TextField(
                controller: priceCtrl,
                decoration: InputDecoration(
                  prefixText: '£',
                  labelText: t('bid.price'),
                ),
                keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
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
                if (price < minPrice) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Asgari fiyat £${minPrice.toStringAsFixed(2)}. (Minimum price)',
                      ),
                    ),
                  );
                  return;
                }
                ref.read(repoProvider).addBid(
                  requestId: widget.requestId,
                  supplierId: widget.supplierId,
                  price: price,
                  eta: etaCtrl.text,
                );
                priceCtrl.clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(t('snack.bidSent'))),
                );
                setState(() {});
              },
              child: Text(t('action.send')),
            ),
          ],
        ),
      ],
    );
  }
}