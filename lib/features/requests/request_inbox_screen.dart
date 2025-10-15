import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/providers.dart';
import '../../data/models.dart';
import '../../data/mock_repo.dart';

class RequestInboxScreen extends ConsumerWidget {
  const RequestInboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final requests = repo.requests;

    List<RequestItem> visible;
    if (user.role == Role.dentist) {
      visible = requests.where((r) => r.dentistId == user.id).toList();
    } else {
      // supplier/lab sees all open requests within 200 km for demo
      visible = requests.where((r) => r.status == RequestStatus.requested).toList();
    }

    String statusLabel(RequestStatus s) => switch (s) {
      RequestStatus.requested => 'Requested',
      RequestStatus.accepted => 'Accepted',
      RequestStatus.completed => 'Completed',
    };

    User findUser(String id) => repo.users.firstWhere((u) => u.id == id);

    return Scaffold(
      appBar: AppBar(title: const Text('Requests')),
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
          final dentist = findUser(r.dentistId);
          return Card(
            child: ListTile(
              title: Text('Materials: ${r.items.map((e) => e.name).join(', ')}'),
              subtitle: Text('By ${dentist.name} • ${statusLabel(r.status)} • ${created} • ${r.maxDistanceKm.toStringAsFixed(0)} km radius'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/request/${r.id}'),
            ),
          );
        },
      ),
    );
  }
}