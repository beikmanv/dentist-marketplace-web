import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../data/models.dart';
import 'widgets/request_app_bar.dart';
import 'tabs/details_tab.dart';
import 'tabs/bids_tab.dart';
import 'tabs/files_tab.dart';
import '../chat/chat_dialog.dart';

// ------------------------------------------------------------
// RequestDetailScreen  (restored)
// ------------------------------------------------------------
class RequestDetailScreen extends ConsumerWidget {
  final String requestId;
  const RequestDetailScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final extra = GoRouterState.of(context).extra;
    final String? backTo = (extra is Map && extra['backTo'] is String)
        ? extra['backTo'] as String
        : null;

    // Be tolerant to eventual consistency: show a loader until the request arrives
    final match = repo.requests.where((e) => e.id == requestId).toList();
    if (match.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final r = match.first;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: RequestAppBar(r: r, backTo: backTo),
        bottomNavigationBar: RequestBottomActions(r: r),
        body: TabBarView(children: [
          DetailsTab(r: r),
          BidsTab(r: r),
          const FilesTab(),
        ]),
      ),
    );
  }
}

// ------------------------------------------------------------
// RequestBottomActions  (your existing implementation, unchanged)
// ------------------------------------------------------------
class RequestBottomActions extends ConsumerWidget {
  const RequestBottomActions({super.key, required this.r});
  final RequestItem r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(repoProvider); // non-reactive
    final user = ref.watch(currentUserProvider);
    if (user == null) return const SizedBox.shrink();

    final isDentist = user.role == Role.dentist;
    final isLab = user.role == Role.lab;

    final bool canMarkCompleted =
        isDentist && r.dentistId == user.id && r.status == RequestStatus.delivered;

    // Lab can Accept/Decline if this request directly targets this lab
    final bool canLabDecide = isLab &&
        r.type == RequestType.labwork &&
        r.status == RequestStatus.requested &&
        r.targetId == user.id;

    // Lab can Bid (offer price) when it's an open labwork request (no specific lab targeted)
    final bool canLabBid = isLab &&
        r.type == RequestType.labwork &&
        r.status == RequestStatus.requested &&
        (r.targetId == null || r.targetId!.isEmpty);

    return BottomAppBar(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            FilledButton.tonal(
              onPressed: () => showDialog(
                context: context,
                builder: (_) => ChatDialog(requestId: r.id),
              ),
              child: Text('action.chat'.tr()),
            ),
            const Spacer(),

            // --- Lab bid (offer price) ---
            if (canLabBid)
              FilledButton.icon(
                icon: const Icon(Icons.local_offer),
                label: Text('labs.offerPrice'.tr()),
                onPressed: () async {
                  FocusScope.of(context).unfocus();
                  final priceCtrl = TextEditingController();
                  final etaCtrl = TextEditingController(text: '24');
                  final noteCtrl = TextEditingController();

                  final confirmed = await showModalBottomSheet<bool>(
                    context: context,
                    isScrollControlled: true,
                    builder: (ctx) {
                      return Padding(
                        padding: EdgeInsets.only(
                          left: 16,
                          right: 16,
                          top: 16,
                          bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text('labs.offerPriceTitle'.tr(),
                                style: Theme.of(ctx).textTheme.titleMedium),
                            const SizedBox(height: 12),
                            TextField(
                              controller: priceCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Price'),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: etaCtrl,
                              keyboardType: TextInputType.number,
                              decoration:
                                  const InputDecoration(labelText: 'ETA (hours)'),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: noteCtrl,
                              decoration:
                                  const InputDecoration(labelText: 'Note (optional)'),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: const Text('Cancel'),
                                ),
                                const SizedBox(width: 8),
                                FilledButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  child: const Text('Submit'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );

                  if (confirmed == true) {
                    final price = double.tryParse(priceCtrl.text.trim());
                    final eta = int.tryParse(etaCtrl.text.trim());
                    final note = noteCtrl.text.trim();

                    if (price == null || eta == null) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('common.invalidInput'.tr())),
                        );
                      }
                      return;
                    }

                    try {
                      await repo.submitLabBid(
                        requestId: r.id,
                        labId: user.id,
                        price: price,
                        etaHours: eta,
                        note: note.isEmpty ? null : note,
                      );
                      ref.invalidate(requestsProvider);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('labs.offerSubmitted'.tr())),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed: $e')),
                        );
                      }
                    }
                  }
                },
              ),

            // --- Dentist mark completed ---
            if (canMarkCompleted)
              FilledButton(
                onPressed: () {
                  repo.completeRequest(r.id);
                  ref.invalidate(requestsProvider);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('action.completed'.tr())),
                    );
                  }
                },
                child: Text('action.markCompleted'.tr()),
              ),

            // --- Lab accept/decline for direct-targeted requests ---
            if (canLabDecide)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FilledButton(
                    onPressed: () {
                      repo.acceptLabRequestBy(requestId: r.id, labId: user.id);
                      ref.invalidate(requestsProvider);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('action.accept'.tr())),
                        );
                      }
                    },
                    child: Text('action.accept'.tr()),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonal(
                    onPressed: () {
                      repo.declineLabRequest(r.id);
                      ref.invalidate(requestsProvider);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('action.decline'.tr())),
                        );
                      }
                    },
                    child: Text('action.decline'.tr()),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}