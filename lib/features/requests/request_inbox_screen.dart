import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../core/providers.dart';
import '../../data/models.dart';
import '../../core/app_actions.dart';

class RequestsInboxScreen extends ConsumerWidget {
  const RequestsInboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;

    // Role-aware feeds from repo (prevents labs seeing supplier RFQs and vice versa)
    List<RequestItem> visible;
    switch (user.role) {
      case Role.dentist:
        // Dentist: only their own requests (any kind)
        visible = repo.requests.where((r) => r.dentistId == user.id).toList();
        break;
      case Role.lab:
        // Lab: only labwork requests targeting this lab and awaiting acceptance
        visible = repo.labInbox(labId: user.id);
        break;
      case Role.supplier:
        // Supplier: open, unassigned materials RFQs
        visible = repo.supplierRfqFeed(supplierId: user.id);
        break;
    }

    visible.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      appBar: AppBar(
        title: Text('requestsInbox.title'.tr()),
        actions: appActions(context, ref),
      ),

      // Dentists can start a new request (choose Materials vs Lab)
      floatingActionButton: user.role == Role.dentist
          ? FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: Text('requestsInbox.newRequest'.tr()),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            showDragHandle: true,
            builder: (_) => SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.shopping_bag_outlined),
                    title: Text('requestsInbox.materialOrder'.tr()),
                    subtitle: Text('requestsInbox.materialOrderSubtitle'.tr()),
                    onTap: () {
                      Navigator.pop(context);
                      context.push('/material/new');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.biotech_outlined),
                    title: Text('requestsInbox.requestLaboratory'.tr()),
                    subtitle: Text('requestsInbox.requestLaboratorySubtitle'.tr()),
                    onTap: () {
                      Navigator.pop(context);
                      context.push('/labs');
                    },
                  ),
                  const SizedBox(height: 6),
                ],
              ),
            ),
          );
        },
      )
          : null,

      body: visible.isEmpty
          ? (user.role == Role.dentist
              ? _EmptyInbox(
                  onMaterial: () => context.push('/material/new'),
                  onLab: () => context.push('/labs'),
                  onDemo: () {
                    // Optional: quick demo to land on detail immediately
                    final id = repo.createMaterialsRequest(
                      dentistId: user.id,
                      items: [MaterialItem('demo-gi-cement', 'Glass Ionomer Cement')],
                      maxDistanceKm: 20,
                    );
                    final backTo = GoRouterState.of(context).uri.toString();
                    context.push('/request/$id', extra: {'backTo': backTo});
                  },
                )
              : Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text('requestsInbox.noRequestsYet'.tr()),
                  ),
                ))
          : ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: visible.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final r = visible[i];
          final created = DateFormat('MMM d, HH:mm').format(r.createdAt);

          // Safe dentist name lookup
          final dentistMatches =
          repo.users.where((u) => u.id == r.dentistId);
          final dentist =
          dentistMatches.isEmpty ? '—' : dentistMatches.first.name;

          String title;
          if (r.type == RequestType.materials) {
            title = '${'requestsInbox.materials'.tr()}: ${r.items.isNotEmpty ? r.items.map((e) => e.name).join(', ') : '—'}';
          } else {
            // Treat any non-material request as a Lab request.
            // If your demo stores lab requests as a single item like
            // "Laboratory Case for <Lab>", show that label; otherwise fallback.
            final labLabel = r.items.isNotEmpty ? r.items.first.name : 'Case';
            title = '${'requestsInbox.lab'.tr()}: $labLabel';
          }
          final canDelete = user.role == Role.dentist && r.dentistId == user.id;

          return Dismissible(
            key: ValueKey(r.id),
            direction: (user.role == Role.dentist && r.dentistId == user.id)
                ? DismissDirection.horizontal
                : DismissDirection.none,
            background: Container(
              color: Colors.red.withOpacity(.1),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Icon(Icons.delete, color: Colors.red),
            ),
            secondaryBackground: Container(
              color: Colors.red.withOpacity(.1),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Icon(Icons.delete, color: Colors.red),
            ),
            confirmDismiss: (_) async {
              return await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text('requestsInbox.deleteRequestTitle'.tr()),
                  content: Text('requestsInbox.deleteRequestContent'.tr()),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text('common.cancel'.tr())),
                    FilledButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text('common.delete'.tr())),
                  ],
                ),
              );
            },
            onDismissed: (_) {
              final repoW = ref.read(repoProvider);
              repoW.deleteRequest(r.id);

              // refresh only this screen without resetting the repo
              final here = GoRouterState.of(context).uri.toString();
              context.replace(here);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('requestsInbox.requestDeleted'.tr())),
              );
          },
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.inventory_2_outlined),
                title: Text(title),
                subtitle: Text(
                  '${'requestsInbox.by'.tr()} $dentist • ${r.status.name.toUpperCase()} • $created',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (canDelete)
                      IconButton(
                        tooltip: 'common.delete'.tr(),
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text('requestsInbox.deleteRequestTitle'.tr()),
                              content: Text('requestsInbox.deleteRequestContent'.tr()),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, false),
                                  child: Text('common.cancel'.tr()),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: Text('common.delete'.tr()),
                                ),
                              ],
                            ),
                          );
                          if (ok == true) {
                            final repoW = ref.read(repoProvider);
                            repoW.deleteRequest(r.id);
                            final here = GoRouterState.of(context).uri.toString();
                            context.replace(here);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('requestsInbox.requestDeleted'.tr())),
                            );
                          }
                        },
                      ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
                onTap: () {
                  final backTo = GoRouterState.of(context).uri.toString();
                  context.push('/request/${r.id}', extra: {'backTo': backTo});
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EmptyInbox extends StatelessWidget {
  const _EmptyInbox({
    required this.onMaterial,
    required this.onLab,
    required this.onDemo,
  });

  final VoidCallback onMaterial;
  final VoidCallback onLab;
  final VoidCallback onDemo;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('requestsInbox.noRequestsYet'.tr(),
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(color: Colors.redAccent)),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onDemo,
                icon: const Icon(Icons.bolt),
                label: Text('requestsInbox.createDemoRequest'.tr()),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: onMaterial,
                icon: const Icon(Icons.shopping_bag_outlined),
                label: Text('requestsInbox.materialOrder'.tr()),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: onLab,
                icon: const Icon(Icons.biotech_outlined),
                label: Text('requestsInbox.requestLaboratory'.tr()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}