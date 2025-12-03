import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_mvp/core/i18n.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/user_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/info_badge.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/progress_row.dart';
import 'package:dental_marketplace_mvp/utils/map_apis.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LabworkDetailTab extends ConsumerWidget {
  const LabworkDetailTab({super.key, required this.r});
  final LabworkRequest r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        return UserDependentBuilder(
          userId: r.senderId,
          onUserFound: (sender) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  InfoBadge(
                    icon: Icons.person,
                    label: t('detail.dentist'),
                    value: sender.profile.name,
                  ),
                  InfoBadge(
                    icon: Icons.flag,
                    label: t('detail.status'),
                    value: t('status.${r.status.name}'),
                  ),
                  InfoBadge(
                    icon: Icons.category,
                    label: t('detail.type'),
                    value: t('detail.labwork'),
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
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    r.note!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              if (u.role == UserRole.lab &&
                  r.recipientId == u.id) ...[
                const SizedBox(height: 16),
                Text(
                 t('detail.caseProgress'),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(height: 6),
                LabworkProgressRow(requestId: r.id),
              ],
            ],
          ),
        );
      },
    );
  }
}

class MaterialsDetailTab extends ConsumerWidget {
  const MaterialsDetailTab({super.key, required this.r});
  final MaterialsRequest r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        return UserDependentBuilder(
          userId: r.senderId,
          onUserFound: (sender) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  InfoBadge(
                    icon: Icons.person,
                    label: t('detail.dentist'),
                    value: sender.profile.name,
                  ),
                  InfoBadge(
                    icon: Icons.flag,
                    label: t('detail.status'),
                    value: t('status.${r.status.name}'),
                  ),
                  InfoBadge(
                    icon: Icons.place,
                    label: t('detail.radius'),
                    value: '${r.catchmentAreaKm.toStringAsFixed(2)} km',
                  ),
                  InfoBadge(
                    icon: Icons.category,
                    label: t('detail.type'),
                    value: t('detail.materials'),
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
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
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
                children: r.materials
                    !.map((e) => Chip(label: Text('${e.itemName.tr(context)} - ${e.skuName.tr(context)} (${e.quantity})')))
                    .toList(),
              ),
              if (u.role == UserRole.supplier &&
                  r.status == MaterialsStatus.accepted &&
                  r.recipientId == u.id) ...[
                const SizedBox(height: 16),
                Text(
                  t('detail.caseProgress'),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(height: 6),
                MaterialsProgressRow(requestId: r.id),
              ],
            ],
          ),
        );
      },
    );
  }
}
