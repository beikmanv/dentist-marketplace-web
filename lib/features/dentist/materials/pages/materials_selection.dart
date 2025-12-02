import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/dentist/widgets/material_tree.dart';
import 'package:dental_marketplace_mvp/providers/material_providers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MaterialsSelectionScreen extends ConsumerWidget {
  const MaterialsSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materialsAsync = ref.watch(groupedMaterialsProvider);
    final orders = ref.watch(materialOrderControllerProvider);

    return materialsAsync.when(
      data: (materialsTree) {
        return Scaffold(
          appBar: AppBar(
            title: Text('materials.selectTitle'.tr()), // localized title
            actions: appActions(
              context,
              ref,
              includeInbox: true,
              includeMap: true,
              includeChat: true,
            ),
          ),
          body: ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: materialsTree.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (_, i) {
              final node = materialsTree[i];
              return MaterialTreeBuilder(node: node);
            },
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: FilledButton.icon(
                icon: const Icon(Icons.shopping_bag),
                label: Text('materials.goToCart'.tr()),
                onPressed: orders.isEmpty
                    ? null
                    : () => context.push('/dentist/materials/new/confirm'),
              ),
            ),
          ),
        );
      },
      error: (Object _, _) => SizedBox.shrink(),
      loading: () => SizedBox.shrink(),
    );
  }
}
