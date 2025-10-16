import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../data/models.dart';
import 'package:go_router/go_router.dart';

class MaterialNewScreen extends ConsumerStatefulWidget {
  const MaterialNewScreen({super.key});

  @override
  ConsumerState<MaterialNewScreen> createState() => _MaterialNewScreenState();
}

class _MaterialNewScreenState extends ConsumerState<MaterialNewScreen> {
  final _items = <MaterialItem>[
    const MaterialItem('m1', 'Composite Resin A2'),
    const MaterialItem('m2', 'Alginate Powder'),
    const MaterialItem('m3', 'Impression Trays'),
    const MaterialItem('m4', 'Zirconia Block 98mm'),
    const MaterialItem('m5', 'Etching Gel 37%'),
  ];
  final _selected = <MaterialItem>{};
  double _maxDistanceKm = 20;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Material Order')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (_, i) {
                final it = _items[i];
                final selected = _selected.contains(it);
                return CheckboxListTile(
                  value: selected,
                  title: Text(it.name),
                  onChanged: (_) {
                    setState(() => selected ? _selected.remove(it) : _selected.add(it));
                  },
                );
              },
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Text('Distance:'),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('20 km'),
                  selected: _maxDistanceKm == 20,
                  onSelected: (_) => setState(() => _maxDistanceKm = 20),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('City'),
                  selected: _maxDistanceKm == 50,
                  onSelected: (_) => setState(() => _maxDistanceKm = 50),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Nationwide'),
                  selected: _maxDistanceKm == 9999,
                  onSelected: (_) => setState(() => _maxDistanceKm = 9999),
                ),
                const Spacer(),
                ElevatedButton.icon(
                  icon: const Icon(Icons.send),
                  label: const Text('Confirm RFQ'),
                  onPressed: _selected.isEmpty || user == null
                      ? null
                      : () {
                    final repo = ref.read(repoProvider);
                    final id = repo.createMaterialsRequest(
                      dentistId: user.id,
                      items: _selected.toList(),
                      maxDistanceKm: _maxDistanceKm,
                    );
                    context.push('/material/$id/offers');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
