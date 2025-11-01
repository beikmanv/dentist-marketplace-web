import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

import '../../core/i18n.dart';        // t('...')
import '../../core/providers.dart';   // repoProvider, currentUserProvider, requestsProvider
import '../../data/models.dart';
import '../chat/chat_dialog.dart';
import '../../core/app_actions.dart';

// ----------------------
// Helpers
// ----------------------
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
  }
}

String statusLabel(RequestStatus s) => switch (s) {
  RequestStatus.requested => t('status.requested'),
  RequestStatus.accepted => t('status.accepted'),
  RequestStatus.inProgress => t('status.inProgress'),
  RequestStatus.ready => t('status.ready'),
  RequestStatus.delivered => t('status.delivered'),
  RequestStatus.completed => t('status.completed'),
  RequestStatus.cancelled => t('status.cancelled'),
};

// ----------------------
// Screen
// ----------------------
class RequestDetailScreen extends ConsumerWidget {
  final String requestId;
  const RequestDetailScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;

    final extra = GoRouterState.of(context).extra;
    final String? backTo = (extra is Map && extra['backTo'] is String)
        ? extra['backTo'] as String
        : null;

    // Safer lookup
    final matches = repo.requests.where((e) => e.id == requestId);
    if (matches.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final r = matches.first;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: _RequestAppBar(r: r, backTo: backTo),
        bottomNavigationBar: _BottomActions(r: r),
        body: TabBarView(
          children: [
            _DetailsTab(r: r),
            _BidsTab(r: r),
            const _FilesTab(),
          ],
        ),
      ),
    );
  }
}

// ----------------------
// AppBar
// ----------------------
class _RequestAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const _RequestAppBar({required this.r, required this.backTo});
  final RequestItem r;
  final String? backTo;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 48);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: 'Back',
        onPressed: () {
          final router = GoRouter.of(context);
          if (router.canPop()) {
            router.pop();
          } else if (backTo != null && backTo!.isNotEmpty) {
            router.go(backTo!);
          } else {
            router.go('/dentist/home');
          }
        },
      ),
      title: Text('${t('detail.title.prefix')}${r.id.substring(0, 6)}'),
      actions: appActions(
        context,
        ref,
        includeInbox: true,
        includeMap: false,
        includeChat: true,
      ),
      bottom: TabBar(
        tabs: [
          Tab(text: t('detail.tabs.details')),
          Tab(text: t('detail.tabs.bids')),
          Tab(text: t('detail.tabs.files')),
        ],
      ),
    );
  }
}

// ----------------------
// Bottom Actions (Chat + role-guarded actions)
// ----------------------
class _BottomActions extends ConsumerWidget {
  const _BottomActions({required this.r});
  final RequestItem r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final isDentist = user.role == Role.dentist;
    final isLab = user.role == Role.lab;

    return BottomAppBar(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(children: [
          FilledButton.tonal(
            onPressed: () => showDialog(
              context: context,
              builder: (_) => ChatDialog(requestId: r.id),
            ),
            child: Text(t('action.chat')),
          ),
          const Spacer(),
          if (isDentist && r.status == RequestStatus.delivered)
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
                      repo.acceptLabRequestBy(requestId: r.id, labId: user.id);
                      ref.invalidate(requestsProvider);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Request accepted.')),
                      );
                    },
                    child: Text(t('action.accept')),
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
                    child: Text(t('action.decline')),
                  ),
              ],
            ),
        ]),
      ),
    );
  }
}

// ----------------------
// Tab 1: Details
// ----------------------
class _DetailsTab extends ConsumerWidget {
  const _DetailsTab({required this.r});
  final RequestItem r;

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final isLab = user.role == Role.lab;

    final dentistMatch = repo.users.where((u) => u.id == r.dentistId);
    final dentistName = dentistMatch.isEmpty ? '—' : dentistMatch.first.name;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _InfoBadge(icon: Icons.person, label: t('detail.dentist'), value: dentistName),
            _InfoBadge(icon: Icons.flag, label: t('detail.status'), value: statusLabel(r.status)),
            _InfoBadge(icon: Icons.place, label: t('detail.radius'), value: '${r.maxDistanceKm.toStringAsFixed(0)} km'),
            _InfoBadge(icon: Icons.category, label: t('detail.type'), value: r.type == RequestType.materials ? 'Materials' : 'Labwork'),
          ],
        ),
        if (r.note != null && r.note!.trim().isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(t('detail.noteFromDentist'), style: Theme.of(context).textTheme.labelMedium),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(r.note!, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
        const SizedBox(height: 12),
        Text(t('detail.materials'), style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: r.items.map((e) => Chip(label: Text(e.name))).toList(),
        ),
        if (isLab && r.type == RequestType.labwork && r.status == RequestStatus.accepted && r.acceptedSupplierId == user.id) ...[
          const SizedBox(height: 16),
          Text('Case progress', style: Theme.of(context).textTheme.labelMedium),
          const SizedBox(height: 6),
          _LabProgressRow(requestId: r.id),
        ],
        if (r.type == RequestType.materials)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              'Asgari toplam fiyat: £${_minPriceForItems(r.items).toStringAsFixed(2)} (Minimum total price)',
              style: const TextStyle(color: Colors.black54),
            ),
          ),
      ],
    );
  }
}

class _LabProgressRow extends ConsumerWidget {
  const _LabProgressRow({required this.requestId});
  final String requestId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final stage = ref.watch(labCaseStageProvider(requestId));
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
        Chip(label: Text('Current: $label')),
        const SizedBox(width: 8),
        if (nextStage() != null)
          FilledButton(
            onPressed: () {
              final ns = nextStage();
              if (ns != null) {
                repo.updateLabCaseStage(requestId, ns);
                ref.invalidate(labCaseStageProvider(requestId));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Stage → ${labelFor(ns)}')),
                );
              }
            },
            child: const Text('Advance'),
          ),
      ],
    );
  }
}

// ----------------------
// Tab 2: Bids
// ----------------------
class _BidsTab extends ConsumerWidget {
  const _BidsTab({required this.r});
  final RequestItem r;

  String _supplierName(WidgetRef ref, String id) {
    final repo = ref.read(repoProvider);
    final m = repo.users.where((u) => u.id == id);
    return m.isEmpty ? '—' : m.first.name;
  }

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (r.type != RequestType.materials) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Direct laboratory request. No bids for labwork.'),
      );
    }

    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final isDentist = user.role == Role.dentist;

    final bids = repo.bidsFor(r.id)..sort((a, b) => a.price.compareTo(b.price));
    final accepted = r.acceptedSupplierId;
    final acceptedBid = accepted == null
        ? null
        : bids.where((b) => b.supplierId == accepted).toList();

    final minPrice = _minPriceForItems(r.items);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(children: [
          Text(t('detail.bids'), style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(width: 8),
          if (accepted != null)
            Chip(label: Text('${t('detail.accepted')}: ${_supplierName(ref, accepted)}')),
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
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Teklif kabul edildi. (Bid accepted.)')),
                        );
                      },
                      child: Text(t('action.accept')),
                    )
                  : (r.acceptedSupplierId == b.supplierId
                      ? const Icon(Icons.verified, color: Colors.green)
                      : const SizedBox.shrink()),
            ),
          ),
        if (user.role == Role.supplier && r.status == RequestStatus.requested)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: _BidComposer(
              requestId: r.id,
              supplierId: user.id,
              minPrice: minPrice,
            ),
          ),
        if (acceptedBid != null && acceptedBid.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text('Kabul edilen teklif: £${acceptedBid.first.price.toStringAsFixed(2)} (ETA ${acceptedBid.first.eta}) (Accepted bid)'),
          ),
        const SizedBox(height: 12),
        if (minPrice > 0)
          Text('Asgari toplam fiyat: £${minPrice.toStringAsFixed(2)} (Minimum total price)', style: const TextStyle(color: Colors.black54)),
      ],
    );
  }
}

// ----------------------
// Tab 3: Files (placeholder)
// ----------------------
class _FilesTab extends StatelessWidget {
  const _FilesTab();
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(t('detail.tabs.files'), style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.upload_file),
            title: const Text('Dosya yükleme (Upload) — Demo'),
            subtitle: const Text('Gerçek sürümde: STL/PLY/DICOM yükleme, önizleme, sürümleme. (In full version: upload & preview)'),
            trailing: FilledButton.tonal(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Demo: Yükleme kapalı. (Upload disabled in demo.)')),
                );
              },
              child: const Text('Yükle (Upload)'),
            ),
          ),
        ),
      ],
    );
  }
}

// ----------------------
// Shared small widgets
// ----------------------
class _InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoBadge({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text('$label: $value'));
  }
}

class _BidComposer extends ConsumerStatefulWidget {
  final String requestId;
  final String supplierId;
  final double minPrice;
  const _BidComposer({required this.requestId, required this.supplierId, required this.minPrice});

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
                decoration: InputDecoration(prefixText: '£', labelText: t('bid.price')),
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
                if (price < minPrice) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Asgari fiyat £${minPrice.toStringAsFixed(2)}. (Minimum price)')),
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