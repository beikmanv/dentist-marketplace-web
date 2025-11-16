import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LabworkProgressRow extends ConsumerWidget {
  const LabworkProgressRow({super.key, required this.requestId});
  final String requestId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requestAsync = ref.watch(labworkRequestByIdProvider(requestId));

    return requestAsync.when(
      data: (request) {
        if (request == null) return const SizedBox.shrink();

        return Row(
          children: [
            Chip(label: Text('status.${request.status.name}'.tr())),
            const SizedBox(width: 8),
            if (_nextStatus(request) != null)
              FilledButton(
                onPressed: () async => await _handleUpdate(ref, context, request),
                child: const Text('Advance'),
              ),
          ],
        );
      },
      error: (_, _) => const SizedBox.shrink(),
      loading: () => const SizedBox.shrink(),
    );
  }

  LabworkStatus? _nextStatus(LabworkRequest r) => switch (r.status) {
    LabworkStatus.backlog => LabworkStatus.inDesign,
    LabworkStatus.inDesign => LabworkStatus.ready,
    LabworkStatus.ready => LabworkStatus.delivered,
    _ => null,
  };

  Future<void> _handleUpdate(
    WidgetRef ref,
    BuildContext context,
    LabworkRequest request,
  ) async {
    final controller = ref.read(labworkRequestControllerProvider.notifier);
    final nextStatus = _nextStatus(request);
    if (nextStatus == null) return;

    try {
      await controller.updateLabworkStatus(id: requestId, status: nextStatus);

      if (context.mounted) showSnackBar(context, 'status.${nextStatus.name}'.tr());
    } catch (e) {
      if (context.mounted) showSnackBar(context, '$e');
    }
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
            Chip(label: Text('status.${request.status.name}'.tr())),
            const SizedBox(width: 8),
            if (_nextStatus(request) != null)
              FilledButton(
                onPressed: () async => await _handleUpdate(ref, context, request),
                child: const Text('Advance'),
              ),
          ],
        );
      },
      error: (_, _) => const SizedBox.shrink(),
      loading: () => const SizedBox.shrink(),
    );
  }

  MaterialsStatus? _nextStatus(MaterialsRequest r) => switch (r.status) {
    MaterialsStatus.accepted => MaterialsStatus.inProgress,
    MaterialsStatus.inProgress => MaterialsStatus.ready,
    MaterialsStatus.ready => MaterialsStatus.delivered,
    MaterialsStatus.delivered => MaterialsStatus.completed,
    _ => null,
  };

  Future<void> _handleUpdate(
    WidgetRef ref,
    BuildContext context,
    MaterialsRequest request,
  ) async {
    final controller = ref.read(materialsRequestControllerProvider.notifier);
    final nextStatus = _nextStatus(request);
    if (nextStatus == null) return;

    try {
      await controller.updateMaterialsStatus(id: requestId, status: nextStatus);

      if (context.mounted) showSnackBar(context, 'status.${nextStatus.name}'.tr());
    } catch (e) {
      if (context.mounted) showSnackBar(context, '$e');
    }
  }
}
