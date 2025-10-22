import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers.dart';
import '../../../../data/models.dart';
import 'package:go_router/go_router.dart';

class LabRequestConfirmPage extends ConsumerStatefulWidget {
  const LabRequestConfirmPage({super.key, required this.labId});
  final String labId;

  @override
  ConsumerState<LabRequestConfirmPage> createState() =>
      _LabRequestConfirmPageState();
}

class _LabRequestConfirmPageState
    extends ConsumerState<LabRequestConfirmPage> {
  final noteCtrl = TextEditingController();
  double _pickupInHours = 2;

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;
    final labMatches = repo.users.where((u) => u.id == widget.labId);
    if (labMatches.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          title: const Text('Confirm Laboratory'),
        ),
        body: const Center(child: Text('Laboratory not found')),
      );
    }
    final lab = labMatches.first;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Confirm Laboratory'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.science_outlined),
            title: Text(lab.name),
            subtitle: Text([
              if (lab.rating != null) '★ ${lab.rating!.toStringAsFixed(1)}',
            ].join(' · ')),
          ),
          const Divider(height: 24),
          const Text('Case notes'),
          const SizedBox(height: 8),
          TextField(
            controller: noteCtrl,
            minLines: 3,
            maxLines: 6,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText:
              'Notes for the lab (shade, tooth #, pickup details, etc.)',
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text('Pickup in'),
              const SizedBox(width: 12),
              Expanded(
                child: Slider(
                  value: _pickupInHours,
                  min: 0.5,
                  max: 24,
                  divisions: 47,
                  label: '${_pickupInHours.toStringAsFixed(1)} h',
                  onChanged: (v) => setState(() => _pickupInHours = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.check),
            label: const Text('Create Request'),
            onPressed: () {
              // TODO: match this to your repo API. If you already have a generic create:
              // final id = repo.createRequest(type: RequestType.lab, dentistId: user.id, labId: lab.id, note: noteCtrl.text, pickupEtaHours: _pickupInHours);
              // If you have a specific method:
              // final id = repo.createLabRequest(...);

              final id = repo.createMaterialsRequest(
                dentistId: user.id,
                items: [
                  MaterialItem(
                    'lab-${lab.id}', // id (String)
                    'Laboratory Case for ${lab.name}', // name (String)
                  ),
                ],
                maxDistanceKm: 0, // labs are direct, so distance doesn’t matter
              );

              // Preserve precise back behavior
              final backTo = GoRouterState.of(context).uri.toString();
              context.push('/request/$id', extra: {'backTo': backTo});
            },
          ),
        ],
      ),
    );
  }
}