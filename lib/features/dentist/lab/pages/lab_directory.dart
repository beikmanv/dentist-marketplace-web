import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers.dart';
import '../../../../data/models.dart';

class LabDirectoryPage extends ConsumerWidget {
  const LabDirectoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    // Adjust role check if your model differs
    final labs = repo.users.where((u) => u.role == Role.lab).toList()
      ..sort((a, b) => (b.rating ?? 0).compareTo(a.rating ?? 0));

    return Scaffold(
      appBar: AppBar(title: const Text('Laboratories')),
      body: labs.isEmpty
          ? const Center(child: Text('No labs found nearby'))
          : ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: labs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) {
          final lab = labs[i];
          final subtitle = [
            if (lab.rating != null) '★ ${lab.rating!.toStringAsFixed(1)}',
          ].join(' · ');
          return Card(
            child: ListTile(
              leading: const Icon(Icons.science_outlined),
              title: Text(lab.name),
              subtitle: Text(subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/labs/${lab.id}/confirm'),
            ),
          );
        },
      ),
    );
  }
}