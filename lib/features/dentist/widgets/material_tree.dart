import 'package:dental_marketplace_models/models/material.dart' as m;
import 'package:dental_marketplace_mvp/providers/material_providers.dart';
import 'package:dental_marketplace_mvp/utils/map_apis.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MaterialTreeBuilder extends StatelessWidget {
  final m.MaterialTree node;

  const MaterialTreeBuilder({super.key, required this.node});

  @override
  Widget build(BuildContext context) {
    if (node.children.isEmpty) {
      return _MaterialTreeLeaf(leaf: node.item);
    }

    return ExpansionTile(
      title: Text(node.item.name.tr(context)),
      childrenPadding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      children: [
        for (final child in node.children) MaterialTreeBuilder(node: child),
      ],
    );
  }
}

class _MaterialTreeLeaf extends ConsumerWidget {
  final m.Material leaf;

  const _MaterialTreeLeaf({required this.leaf});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skuList = leaf.skus;

    debugPrint(leaf.prettify());

    return ExpansionTile(
      title: Text(leaf.name.tr(context)),
      childrenPadding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                for (final sku in skuList) _SkuChoice(leaf: leaf, sku: sku),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _SkuChoice extends ConsumerWidget {
  final m.Material leaf;
  final m.MaterialSku sku;

  const _SkuChoice({required this.leaf, required this.sku});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(materialOrderControllerProvider);

    final key = '${leaf.id}::${sku.skuId}';
    final existing = orders[key];
    final isSelected = existing != null;
    final quantity = existing?.quantity ?? 0;

    return FilterChip(
      label: Text('${sku.name.tr(context)} ($quantity)'),
      selected: isSelected,
      onSelected: (_) =>
          _toggle(ref, leaf.id, leaf.name, sku.skuId, sku.name, isSelected),
    );
  }

  void _toggle(
    WidgetRef ref,
    String itemId,
    Map<String, String> itemName,
    String skuId,
    Map<String, String> skuName,
    bool isSelected,
  ) {
    if (isSelected) {
      ref
          .read(materialOrderControllerProvider.notifier)
          .removeOrder(itemId, skuId);

      return;
    }

    ref
        .read(materialOrderControllerProvider.notifier)
        .addOrder(
          m.MaterialOrder(
            itemId: itemId,
            itemName: itemName,
            skuId: skuId,
            skuName: skuName,
            quantity: 1,
          ),
        );
  }
}
