import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../shared/catalog/data/catalog_models.dart' as cat;
import '../../../../shared/catalog/providers.dart'; // (you don't use it here, but fine to keep)
import '../../../../../data/models.dart' as domain;
import '../../../../../core/providers.dart';

class MaterialsTwoConfirmPage extends ConsumerStatefulWidget {
  const MaterialsTwoConfirmPage({super.key});

  @override
  ConsumerState<MaterialsTwoConfirmPage> createState() =>
      _MaterialsTwoConfirmPageState();
}

class _MaterialsTwoConfirmPageState
    extends ConsumerState<MaterialsTwoConfirmPage> {
  late final List<cat.MaterialItem> _items;
  final Map<String, int> _qty = {};
  double _maxDistanceKm = 20;

  // Default: Hatay
  static const _hatay = LatLng(36.2021, 36.1600);
  LatLng _dest = _hatay;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final extra = GoRouterState.of(context).extra;
    _items = (extra as List<cat.MaterialItem>? ?? const []);
    for (final it in _items) {
      _qty.putIfAbsent(it.id, () => 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(currentUserProvider);
    final lang = context.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text('materials.confirm.title'.tr()),
      ),
      body: _items.isEmpty
          ? Center(child: Text('materials.confirm.empty'.tr()))
          : Column(
        children: [
          // Distance controls
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'materials.confirm.distanceTitle'.tr(),
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ChoiceChip(
                      label: Text('materials.distance.20km'.tr()),
                      selected: _maxDistanceKm == 20,
                      onSelected: (_) =>
                          setState(() => _maxDistanceKm = 20),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('materials.distance.city'.tr()),
                      selected: _maxDistanceKm == 50,
                      onSelected: (_) =>
                          setState(() => _maxDistanceKm = 50),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('materials.distance.nation'.tr()),
                      selected: _maxDistanceKm == 9999,
                      onSelected: (_) =>
                          setState(() => _maxDistanceKm = 9999),
                    ),
                    const Spacer(),
                    Text(
                      '${_maxDistanceKm.toInt()} km',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
                ),
                Slider(
                  min: 5,
                  max: 200,
                  value: _maxDistanceKm.clamp(5, 200),
                  onChanged: (v) => setState(() => _maxDistanceKm = v),
                ),
              ],
            ),
          ),

          // Map + Cart area (fixes overflow)
          Expanded(
            child: Column(
              children: [
                // Map gets flexible space
                Flexible(
                  flex: 10,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: FlutterMap(
                        options: MapOptions(
                          initialCenter: _dest,
                          initialZoom: 11,
                          onTap: (_, latLng) {
                            setState(() => _dest = latLng);
                          },
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: 'com.example.app',
                          ),
                          MarkerLayer(
                            markers: [
                              Marker(
                                point: _dest,
                                width: 40,
                                height: 40,
                                child: const Icon(
                                  Icons.location_on,
                                  size: 36,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Cart list takes remaining space
                Expanded(
                  flex: 3,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: _items.length,
                    separatorBuilder: (_, __) =>
                    const SizedBox(height: 8),
                    itemBuilder: (_, i) {
                      final m = _items[i];
                      final q = _qty[m.id] ?? 1;
                      return _CartRow(
                        title: m.name.text(lang),
                        subtitle: Text('ID: ${m.id}'),
                        quantity: q,
                        onMinus: () => setState(() {
                          final cur = _qty[m.id] ?? 1;
                          if (cur > 1) _qty[m.id] = cur - 1;
                        }),
                        onPlus: () => setState(
                                () => _qty[m.id] = (_qty[m.id] ?? 1) + 1),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // Post request
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  icon: const Icon(Icons.send),
                  label: Text('materials.confirm.post'.tr()),
                  onPressed: (_items.isEmpty || me == null)
                      ? null
                      : () {
                    // Map catalog items → domain items with localized names
                    final domainItems = _items
                        .expand(
                          (m) => List.generate(
                        _qty[m.id] ?? 1,
                            (_) => domain.MaterialItem(
                          m.id,
                          m.name.text(lang),
                        ),
                      ),
                    )
                        .toList(growable: false);

                    final repo = ref.read(repoProvider);
                    final id = repo.createMaterialsRequest(
                      dentistId: me.id,
                      items: domainItems,
                      maxDistanceKm: _maxDistanceKm,
                      // destination: _dest, // add to repo signature if you want to store
                    );

                    context.go('/request/$id');
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartRow extends StatelessWidget {
  final String title;
  final Widget? subtitle;
  final int quantity;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const _CartRow({
    required this.title,
    this.subtitle,
    required this.quantity,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: subtitle,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: onMinus, icon: const Icon(Icons.remove_circle)),
            Text('$quantity', style: Theme.of(context).textTheme.titleMedium),
            IconButton(onPressed: onPlus, icon: const Icon(Icons.add_circle)),
          ],
        ),
      ),
    );
  }
}