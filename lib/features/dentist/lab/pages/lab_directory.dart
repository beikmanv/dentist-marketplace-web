import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class LabDirectoryPage extends ConsumerWidget {
  const LabDirectoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labsAsync = ref.watch(labsProvider);

    return labsAsync.when(
      data: (labs) {
        return Scaffold(
          appBar: AppBar(
            title: Text('labs.title'.tr()),
            actions: appActions(
              context,
              ref,
              includeInbox: true,
              includeMap: true,
              includeChat: true,
            ),
          ),
          body: labsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Center(child: Text('common.error'.tr())),
            data: (labs) {
              if (labs == null || labs.isEmpty) {
                // optional: friendly empty — but usually there will be at least lab@gmail.com
                return Center(child: Text('labs.empty'.tr()));
              }
              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: labs.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (_, i) {
                  final lab = labs[i];
                  final subtitle =
                      '★ ${lab.profile.averageRating.toStringAsFixed(2)}';
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.science_outlined),
                      title: Text(lab.name),
                      subtitle: Text(subtitle),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        debugPrint(
                          '🟦 [LabDirectory] tap → labId=${lab.id} name=${lab.name}',
                        );
                        context.push('/dentist/labs/${lab.id}/confirm');
                      },
                    ),
                  );
                },
              );
            },
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('common.error'.tr()))),
    );
  }
}
