import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

String labelFor(LabCaseStage s) => switch (s) {
  LabCaseStage.pickup => 'Pickup',
  LabCaseStage.inDesign => 'In Design',
  LabCaseStage.ready => 'Ready',
  LabCaseStage.delivered => 'Delivered',
};

class LabworkProgressRow extends ConsumerWidget {
  const LabworkProgressRow({super.key, required this.requestId});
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

    return Row(
      children: [
        Chip(label: Text('Current: $label')),
        const SizedBox(width: 8),
        if (nextStage() != null)
          FilledButton(
            onPressed: () {
              final ns = nextStage();
              if (ns != null) {
                repo.updateLabCaseStage(requestId, ns);
                ref.invalidate(labCaseStageProvider(requestId));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Stage → ${labelFor(ns)}')),
                );
              }
            },
            child: const Text('Advance'),
          ),
      ],
    );
  }
}

class MaterialsProgressRow extends ConsumerWidget {
  const MaterialsProgressRow({super.key, required this.requestId});
  final String requestId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requestAsync = ref.watch(materialsRequestByIdProvider(requestId));

    return requestAsync.when(
      data: (request) {
        if (request == null) return const SizedBox.shrink();

        return Row(
          children: [
            Chip(label: Text('Current: $')),
            const SizedBox(width: 8),
            if (nextStage(request) != null)
              FilledButton(
                onPressed: () {
                  final ns = nextStage(request);
                  if (ns != null) {
                    repo.updateLabCaseStage(requestId, ns);
                    ref.invalidate(labCaseStageProvider(requestId));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Stage → ${labelFor(ns)}')),
                    );
                  }
                },
                child: const Text('Advance'),
              ),
          ],
        );
      },
      error: (_, _) => const SizedBox.shrink(),
      loading: () => const SizedBox.shrink(),
    );
  }

  MaterialsStatus? nextStage(MaterialsRequest r) => switch (r.status) {
    MaterialsStatus.accepted => MaterialsStatus.inProgress,
    MaterialsStatus.inProgress => MaterialsStatus.ready,
    MaterialsStatus.ready => MaterialsStatus.delivered,
    MaterialsStatus.delivered => MaterialsStatus.completed,
    _ => null
  };
}
