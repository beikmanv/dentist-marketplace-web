import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../data/models.dart';
import '../../data/mock_repo.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

class RequestsInboxScreen extends ConsumerWidget {
  const RequestsInboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final requests = repo.requests;

    List<RequestItem> visible;
    if (user.role == Role.dentist) {
      visible = requests.where((r) => r.dentistId == user.id).toList();
    } else {
      // Supplier/laboratory sees open requests
      visible = requests
          .where((r) => r.status == RequestStatus.requested)
          .toList();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Requests Inbox')),
      floatingActionButton: user.role == Role.dentist
          ? FloatingActionButton.extended(
        onPressed: () => context.push('/request/new'),
        label: const Text('New Request'),
        icon: const Icon(Icons.add),
      )
          : null,
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: visible.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final r = visible[i];
          final created = DateFormat('MMM d, HH:mm').format(r.createdAt);
          final dentist =
              repo.users.firstWhere((u) => u.id == r.dentistId).name;
          return Card(
            child: ListTile(
              title:
              Text('Materials: ${r.items.map((e) => e.name).join(', ')}'),
              subtitle: Text(
                  'By $dentist • ${r.status.name.toUpperCase()} • $created'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/request/${r.id}'),
            ),
          );
        },
      ),
    );
  }
}
