import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../data/models.dart';

class RequestsInboxScreen extends ConsumerWidget {
  const RequestsInboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final requests = repo.requests;

    // Dentist: show their own requests.
    // Others (supplier/lab): open requests (requested).
    List<RequestItem> visible;
    if (user.role == Role.dentist) {
      visible = requests.where((r) => r.dentistId == user.id).toList();
    } else {
      visible = requests
          .where((r) => r.status == RequestStatus.requested)
          .toList();
    }

    visible.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Requests Inbox'),
      ),

      // Dentists can start a new request (choose Materials vs Lab)
      floatingActionButton: user.role == Role.dentist
          ? FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('New Request'),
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
                    title: const Text('Material Order'),
                    subtitle: const Text('Select items, set distance'),
                    onTap: () {
                      Navigator.pop(context);
                      context.push('/material/new');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.biotech_outlined),
                    title: const Text('Request Laboratory'),
                    subtitle: const Text('Pick a lab and confirm'),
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
            title = 'Materials: ${r.items.isNotEmpty ? r.items.map((e) => e.name).join(', ') : '—'}';
          } else if (r.type.toString().toLowerCase().contains('lab')) {
            // If your request model has caseTitle for lab requests, prefer it
            final caseTitle = ((r as dynamic).caseTitle is String)
                ? ((r as dynamic).caseTitle as String)
                : null;
            title = 'Lab: ${caseTitle ?? 'Case'}';
          } else {
            // Fallback for unknown types
            title = r.items.isNotEmpty
                ? r.items.map((e) => e.name).join(', ')
                : 'Request';
          }
          final canDelete = user.role == Role.dentist && r.dentistId == user.id;

          return Dismissible(
            key: ValueKey(r.id),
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
                  title: const Text('Delete request?'),
                  content: const Text('This cannot be undone.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('Cancel')),
                    FilledButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Delete')),
                  ],
                ),
              );
            },
            onDismissed: (_) {
              ref.read(repoProvider).deleteRequest(r.id);
              ref.invalidate(repoProvider); // <-- forces a rebuild
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Request deleted')),
            );
          },
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.inventory_2_outlined),
                title: Text(title),
                subtitle: Text(
                  'By $dentist • ${r.status.name.toUpperCase()} • $created',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (canDelete)
                      IconButton(
                        tooltip: 'Delete',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text('Delete request?'),
                              content: const Text('This cannot be undone.'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, false),
                                  child: const Text('Cancel'),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text('Delete'),
                                ),
                              ],
                            ),
                          );
                          if (ok == true) {
                            ref.read(repoProvider).deleteRequest(r.id);
                            ref.invalidate(repoProvider);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Request deleted')),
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
              Text('No requests yet',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(color: Colors.redAccent)),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onDemo,
                icon: const Icon(Icons.bolt),
                label: const Text('Create demo request'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: onMaterial,
                icon: const Icon(Icons.shopping_bag_outlined),
                label: const Text('Material Order'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: onLab,
                icon: const Icon(Icons.biotech_outlined),
                label: const Text('Request Laboratory'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}