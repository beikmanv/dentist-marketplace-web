import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/core/providers.dart';
import 'package:dental_marketplace_mvp/data/models/material_item.dart';
import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/request_item_providers.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/shared/catalog/data/catalog_models.dart'
    as cat;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

class MaterialsTwoConfirmPage extends ConsumerStatefulWidget {
  const MaterialsTwoConfirmPage({super.key});

  @override
  ConsumerState<MaterialsTwoConfirmPage> createState() =>
      _MaterialsTwoConfirmPageState();
}

class _MaterialsTwoConfirmPageState
    extends ConsumerState<MaterialsTwoConfirmPage> {
  late final List<cat.CatalogMaterial> _items;
  final Map<String, int> _qty = {};
  double _maxDistanceKm = 20;

  static const _hatay = LatLng(36.2021, 36.1600);
  LatLng _dest = _hatay;

  // Add controller for zoom buttons
  final MapController _mapController = MapController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final extra = GoRouterState.of(context).extra;
    _items = (extra as List<cat.CatalogMaterial>? ?? const []);
    for (final it in _items) {
      _qty.putIfAbsent(it.id, () => 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(localeProvider).languageCode;

    final authUserAsync = ref.watch(authControllerProvider);

    return authUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return SignInPrompt(title: 'materials.confirm.title'.tr());
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('materials.confirm.title'.tr()),
            actions: appActions(
              context,
              ref,
              includeInbox: true,
              includeMap: true,
              includeChat: true,
            ),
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
                            value: _maxDistanceKm.clamp(5, 200).toDouble(),
                            onChanged: (v) =>
                                setState(() => _maxDistanceKm = v),
                          ),
                        ],
                      ),
                    ),

                    // Map + cart
                    Expanded(
                      child: Column(
                        children: [
                          // Map area
                          Flexible(
                            flex: 4, // taller map
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Stack(
                                  children: [
                                    FlutterMap(
                                      mapController: _mapController,
                                      options: MapOptions(
                                        initialCenter: _dest,
                                        initialZoom: 13,
                                        minZoom: 3,
                                        maxZoom: 18,
                                        interactionOptions:
                                            const InteractionOptions(
                                              flags: InteractiveFlag.all,
                                            ),
                                        onTap: (_, latLng) =>
                                            setState(() => _dest = latLng),
                                      ),
                                      children: [
                                        TileLayer(
                                          urlTemplate:
                                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                          userAgentPackageName:
                                              'com.example.app',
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
                                                color: Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),

                                    // Zoom buttons
                                    Positioned(
                                      right: 12,
                                      bottom: 12,
                                      child: Column(
                                        children: [
                                          FloatingActionButton.small(
                                            heroTag: 'zoomIn',
                                            onPressed: () {
                                              _mapController.move(
                                                _dest,
                                                _mapController.camera.zoom + 1,
                                              );
                                            },
                                            child: const Icon(Icons.add),
                                          ),
                                          const SizedBox(height: 8),
                                          FloatingActionButton.small(
                                            heroTag: 'zoomOut',
                                            onPressed: () {
                                              _mapController.move(
                                                _dest,
                                                _mapController.camera.zoom - 1,
                                              );
                                            },
                                            child: const Icon(Icons.remove),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Cart list
                          Expanded(
                            flex: 1,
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
                                  onPlus: () =>
                                      setState(() => _qty[m.id] = q + 1),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

          // Confirm / Post button
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: FilledButton.icon(
                icon: const Icon(Icons.send),
                label: Text('materials.confirm.post'.tr()),
                onPressed: (_items.isEmpty)
                    ? null
                    : () {
                        final domainItems = _items
                            .expand(
                              (m) => List.generate(
                                _qty[m.id] ?? 1,
                                (_) => MaterialItem(
                                  m.id,
                                  m.name.text(lang),
                                ),
                              ),
                            )
                            .toList(growable: false);

                        final repo = ref.read(
                          requestItemControllerProvider.notifier,
                        );
                        final id = repo.requestMaterials(
                          dentistUser: currentUser,
                          materials: domainItems,
                          maxDistanceKm: _maxDistanceKm,
                        );

                        final backTo = GoRouterState.of(context).uri.toString();
                        context.push('/request/$id', extra: {'backTo': backTo});
                      },
              ),
            ),
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
    );
  }
}

// ────────────────────────────────────────────────
// CART ROW WIDGET
// ────────────────────────────────────────────────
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
            IconButton(
              onPressed: onMinus,
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text('$quantity', style: Theme.of(context).textTheme.titleMedium),
            IconButton(
              onPressed: onPlus,
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
      ),
    );
  }
}
