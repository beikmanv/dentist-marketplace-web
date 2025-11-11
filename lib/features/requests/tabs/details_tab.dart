import 'package:dental_marketplace_mvp/core/i18n.dart';
import 'package:dental_marketplace_mvp/core/providers.dart';
import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/providers/app_user_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/info_badge.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/lab_progress_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

String statusLabel(RequestStatus s) => switch (s) {
  RequestStatus.requested => t('status.requested'),
  RequestStatus.accepted => t('status.accepted'),
  RequestStatus.inProgress => t('status.inProgress'),
  RequestStatus.ready => t('status.ready'),
  RequestStatus.delivered => t('status.delivered'),
  RequestStatus.completed => t('status.completed'),
  RequestStatus.cancelled => t('status.cancelled'),
};

class DetailsTab extends ConsumerWidget {
  const DetailsTab({super.key, required this.r});
  final RequestItem r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final authUserAsync = ref.watch(authControllerProvider);

    return authUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return const SizedBox.shrink();
        }

        final isLab = currentUser.role == Role.lab;

        final dentistAsync = ref.watch(appUserById(r.dentistId));
        return dentistAsync.when(
          data: (dentist) {
            if (dentist == null) return const SizedBox.shrink();

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    InfoBadge(
                      icon: Icons.person,
                      label: t('detail.dentist'),
                      value: dentist.name,
                    ),
                    InfoBadge(
                      icon: Icons.flag,
                      label: t('detail.status'),
                      value: statusLabel(r.status),
                    ),
                    InfoBadge(
                      icon: Icons.place,
                      label: t('detail.radius'),
                      value: '${r.maxDistanceKm.toStringAsFixed(0)} km',
                    ),
                    InfoBadge(
                      icon: Icons.category,
                      label: t('detail.type'),
                      value: r.type == RequestType.materials
                          ? 'Materials'
                          : 'Labwork',
                    ),
                  ],
                ),
                if (r.note?.trim().isNotEmpty == true) ...[
                  const SizedBox(height: 12),
                  Text(
                    t('detail.noteFromDentist'),
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      r.note!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Text(
                  t('detail.materials'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: r.items
                      .map((e) => Chip(label: Text(e.name)))
                      .toList(),
                ),
                if (isLab &&
                    r.type == RequestType.labwork &&
                    r.status == RequestStatus.accepted &&
                    r.acceptedSupplierId == currentUser.id) ...[
                  const SizedBox(height: 16),
                  Text(
                    'Case progress',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 6),
                  LabProgressRow(requestId: r.id),
                ],
              ],
            );
          },
          loading: () => Center(child: CircularProgressIndicator()),
          error: (e, st) => Center(child: Text('Error: $e')),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
    );
  }
}
