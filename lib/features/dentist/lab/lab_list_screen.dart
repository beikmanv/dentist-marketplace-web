import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../data/models.dart';
import 'package:go_router/go_router.dart';

class LabListScreen extends ConsumerWidget {
  const LabListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labs = ref.watch(labsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Laboratory')),
      body: ListView.separated(
        itemCount: labs.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final AppUser lab = labs[i];
          return ListTile(
            leading: const Icon(Icons.biotech),
            title: Text(lab.name),
            subtitle: Text('Rating: ${lab.rating.toStringAsFixed(1)}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/laboratory/${lab.id}/profile'),
          );
        },
      ),
    );
  }
}
