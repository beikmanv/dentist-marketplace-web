import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../data/models.dart';

class LabProfileScreen extends ConsumerWidget {
  const LabProfileScreen({super.key, this.labId});
  final String? labId; // if null → show current lab’s profile

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final me = ref.watch(currentUserProvider);
    AppUser? lab;
    if (labId == null) {
      lab = me;
    } else {
      final matches = repo.users.where((u) => u.id == labId && u.role == Role.lab);
      lab = matches.isEmpty ? null : matches.first;
    }

    if (lab == null) {
      return const Scaffold(
        body: Center(child: Text('Laboratory not found')),
      );
    }

    final isMine = (me?.id == lab.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laboratory Profile'),
        actions: [
          if (isMine)
            IconButton(
              tooltip: 'Edit (coming soon)',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Edit profile coming soon')),
                );
              },
              icon: const Icon(Icons.edit_outlined),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                child: Text(
                  lab.name.isNotEmpty ? lab.name[0].toUpperCase() : 'L',
                  style: const TextStyle(fontSize: 22),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(lab.name, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_rate_rounded, size: 18),
                        const SizedBox(width: 4),
                        Text(lab.rating.toStringAsFixed(1)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // About
          Text('About', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(lab.about?.isNotEmpty == true ? lab.about! : 'No description yet.'),
          const SizedBox(height: 16),

          // Services / price list (demo)
          Text('Price List (demo)', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _PriceRow('Zirconia crown', '£120–£180'),
          _PriceRow('E.max veneer', '£160–£220'),
          _PriceRow('Night guard', '£70–£100'),
          const SizedBox(height: 16),

          // Gallery (demo)
          Text('Gallery (demo)', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(
              4,
                  (i) => Container(
                width: 140,
                height: 90,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).colorScheme.surfaceVariant,
                ),
                child: const Icon(Icons.image, size: 32),
              ),
            ),
          ),
          const SizedBox(height: 24),

          if (!isMine)
            FilledButton.icon(
              onPressed: () {
                // Jump back to the Dentist flow to request this lab (optional)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Use Dentist > Request Laboratory to create a case.')),
                );
              },
              icon: const Icon(Icons.biotech_outlined),
              label: const Text('Request this Laboratory'),
            ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow(this.name, this.price);
  final String name;
  final String price;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.payments_outlined),
      title: Text(name),
      trailing: Text(price, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}