import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../data/models.dart';
import 'package:go_router/go_router.dart';

class LabProfileScreen extends ConsumerWidget {
  final String labId;
  const LabProfileScreen({super.key, required this.labId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lab = ref.watch(labByIdProvider(labId));
    return Scaffold(
      appBar: AppBar(title: Text(lab.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(lab.about ?? 'No description', style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          Text('Rating: ${lab.rating.toStringAsFixed(1)}'),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            icon: const Icon(Icons.send),
            label: const Text('Create Case'),
            onPressed: () => context.push('/laboratory/new/${lab.id}'),
          ),
        ],
      ),
    );
  }
}
