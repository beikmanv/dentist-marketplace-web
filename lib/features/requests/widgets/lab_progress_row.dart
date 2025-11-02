import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../data/models.dart';

String labelFor(LabCaseStage s) => switch (s) {
  LabCaseStage.pickup => 'Pickup',
  LabCaseStage.inDesign => 'In Design',
  LabCaseStage.ready => 'Ready',
  LabCaseStage.delivered => 'Delivered',
};

class LabProgressRow extends ConsumerWidget {
  const LabProgressRow({super.key, required this.requestId});
  final String requestId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final stage = ref.watch(labCaseStageProvider(requestId));
    final label = labelFor(stage);

    LabCaseStage? nextStage() => switch (stage) {
      LabCaseStage.pickup => LabCaseStage.inDesign,
      LabCaseStage.inDesign => LabCaseStage.ready,
      LabCaseStage.ready => LabCaseStage.delivered,
      LabCaseStage.delivered => null,
    };

    return Row(children: [
      Chip(label: Text('Current: $label')),
      const SizedBox(width: 8),
      if (nextStage() != null)
        FilledButton(
          onPressed: () {
            final ns = nextStage();
            if (ns != null) {
              repo.updateLabCaseStage(requestId, ns);
              ref.invalidate(labCaseStageProvider(requestId));
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Stage → ${labelFor(ns)}')));
            }
          },
          child: const Text('Advance'),
        ),
    ]);
  }
}