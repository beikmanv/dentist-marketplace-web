import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/i18n.dart';        // t('...') translator
import '../../core/providers.dart';   // repoProvider, currentUserProvider, requestsProvider
import '../../data/models.dart';
import '../../data/mock_repo.dart';

enum SearchScopeType { radius, city, country }

class NewRequestScreen extends ConsumerStatefulWidget {
  const NewRequestScreen({super.key});

  @override
  ConsumerState<NewRequestScreen> createState() => _NewRequestScreenState();
}

class _NewRequestScreenState extends ConsumerState<NewRequestScreen> {
  // Stepper: 0 = select, 1 = cart/confirm
  int step = 0;

  // Material selection & quantities
  final List<MaterialItem> selected = [];
  final Map<String, int> quantities = {}; // materialId -> qty

  // Distance + scope
  double radius = 20;
  SearchScopeType scope = SearchScopeType.radius;

  void _toggleItem(MaterialItem m, bool isSelected) {
    setState(() {
      if (isSelected) {
        selected.add(m);
        quantities[m.id] = (quantities[m.id] ?? 0) == 0 ? 1 : quantities[m.id]!;
      } else {
        selected.remove(m);
        quantities.remove(m.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(repoProvider);

    return Scaffold(
      appBar: AppBar(title: Text(t('newRequest.title'))),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Scope presets
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        t('newRequest.maxDistance'),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      ChoiceChip(
                        label: const Text('20 km'),
                        selected: scope == SearchScopeType.radius && radius == 20,
                        onSelected: (_) {
                          setState(() {
                            scope = SearchScopeType.radius;
                            radius = 20;
                          });
                        },
                      ),
                      ChoiceChip(
                        label: const Text('Aynı şehir (Same city)'),
                        selected: scope == SearchScopeType.city,
                        onSelected: (_) => setState(() => scope = SearchScopeType.city),
                      ),
                      ChoiceChip(
                        label: const Text('Tüm ülke (Nationwide)'),
                        selected: scope == SearchScopeType.country,
                        onSelected: (_) => setState(() => scope = SearchScopeType.country),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                if (scope == SearchScopeType.radius)
                  Row(
                    children: [
                      Expanded(
                        child: Slider(
                          min: 1,
                          max: 200,
                          divisions: 199,
                          value: radius,
                          label: radius.toStringAsFixed(0),
                          onChanged: (v) => setState(() => radius = v),
                        ),
                      ),
                      SizedBox(
                        width: 80,
                        child: Text('${radius.toStringAsFixed(0)} km'),
                      ),
                    ],
                  ),

                const SizedBox(height: 12),

                // Step controls
                Row(
                  children: [
                    FilterChip(
                      label: Text('1) ${t('newRequest.selectMaterials')}'),
                      selected: step == 0,
                      onSelected: (_) => setState(() => step = 0),
                    ),
                    const SizedBox(width: 8),
                    FilterChip( // 👈 remove const, add onSelected
                      label: const Text('2) Sepet / Onay (Cart / Confirm)'),
                      selected: step == 1,
                      onSelected: selected.isNotEmpty ? (_) => setState(() => step = 1) : null,
                    ),
                    const Spacer(),
                    if (step == 0)
                      FilledButton.icon(
                        icon: const Icon(Icons.arrow_forward),
                        onPressed:
                        selected.isEmpty ? null : () => setState(() => step = 1),
                        label: const Text('Sepete Git (Go to Cart)'),
                      ),
                    if (step == 1)
                      FilledButton.tonalIcon(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => setState(() => step = 0),
                        label: const Text('Geri (Back)'),
                      ),
                  ],
                ),

                const SizedBox(height: 12),
                const Divider(),

                // Step content
                Expanded(
                  child: step == 0 ? _buildSelect(repo) : _buildCart(repo),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelect(MockRepo repo) {
    return ListView(
      children: [
        Text(
          t('newRequest.selectMaterials'),
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final m in repo.catalog)
              FilterChip(
                label: Text(m.name),
                selected: selected.contains(m),
                onSelected: (v) => _toggleItem(m, v),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildCart(MockRepo repo) {
    final cartItems = selected;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sepet (Cart)',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.separated(
            itemCount: cartItems.length,
            separatorBuilder: (_, __) => const SizedBox(height: 6),
            itemBuilder: (_, i) {
              final m = cartItems[i];
              return Card(
                child: ListTile(
                  title: Text(m.name),
                  subtitle: Text('ID: ${m.id}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () {
                          final q = (quantities[m.id] ?? 1);
                          if (q > 1) {
                            setState(() => quantities[m.id] = q - 1);
                          } else {
                            setState(() {
                              selected.remove(m);
                              quantities.remove(m.id);
                            });
                          }
                        },
                      ),
                      Text('${quantities[m.id] ?? 1}'),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => setState(
                              () => quantities[m.id] = (quantities[m.id] ?? 1) + 1,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Spacer(),
            FilledButton.icon(
              icon: const Icon(Icons.send),
              label: Text(t('newRequest.post')),
              onPressed: cartItems.isEmpty
                  ? null
                  : () {
                final dentistId = ref.read(currentUserProvider)!.id;

                // For the mock: we ignore qty in data model but keep it user-facing.
                final id = ref.read(repoProvider).createMaterialsRequest(
                  dentistId: dentistId,
                  items: List.of(cartItems),
                  maxDistanceKm: scope == SearchScopeType.radius
                      ? radius
                      : (scope == SearchScopeType.city ? 9999 : 999999),
                );

                ref.invalidate(requestsProvider);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(t('snack.requestPosted'))),
                );
                context.go('/request/$id');
              },
            ),
          ],
        ),
      ],
    );
  }
}
