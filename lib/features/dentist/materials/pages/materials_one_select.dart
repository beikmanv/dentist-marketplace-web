import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/catalog/providers.dart';
import '../../../../shared/catalog/data/catalog_models.dart';
import '../../../../core/app_actions.dart';

/// STEP 1 — Browse catalog and select generic items.
/// Passes the selected items to step 2 via GoRouter.extra.
class MaterialsOneSelectPage extends ConsumerStatefulWidget {
  const MaterialsOneSelectPage({super.key});
  @override
  ConsumerState<MaterialsOneSelectPage> createState() => _MaterialsOneSelectPageState();
}

class _MaterialsOneSelectPageState extends ConsumerState<MaterialsOneSelectPage> {
  final _selected = <CatalogMaterial>{};

  @override
  Widget build(BuildContext context) {
    final catalogAsync = ref.watch(catalogProvider);
    final lang = context.locale.languageCode;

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
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('materials.loadError'.tr(args: [e.toString()]))),
        data: (cats) => ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: cats.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) {
            final cat = cats[i];
            return ExpansionTile(
              title: Text(cat.name.text(lang)),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [
                ...cat.children.map((sub) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sub.name.text(context),
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: sub.materials.map((m) {
                            final isSel = _selected.contains(m);
                            return FilterChip(
                              label: Text(m.name.text(lang)),
                              selected: isSel,
                              onSelected: (_) => setState(() {
                                isSel ? _selected.remove(m) : _selected.add(m);
                              }),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),
                      ],
                    )),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            icon: const Icon(Icons.shopping_bag),
            label: Text('materials.goToCart'.tr()),
            onPressed: _selected.isEmpty
                ? null
                : () => context.push('/material/new/confirm', extra: _selected.toList()),
          ),
        ),
      ),
    );
  }
}
