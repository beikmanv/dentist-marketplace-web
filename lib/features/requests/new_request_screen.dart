import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:go_router/go_router.dart';

class NewRequestScreen extends ConsumerStatefulWidget {
  const NewRequestScreen({super.key});

  @override
  ConsumerState<NewRequestScreen> createState() => _NewRequestScreenState();
}

class _NewRequestScreenState extends ConsumerState<NewRequestScreen> {
  // --- demo materials (keep yours if you have a data source) ---
  static const _materials = <String>[
    'Composite Resin A2',
    'Alginate Powder',
    'Impression Trays',
    'Zirconia Block 98mm',
    'Etching Gel 37%',
  ];

  // Hatay (Antakya) default
  LatLng _dest = const LatLng(36.2066, 36.1572);

  final _selected = <String>{'Composite Resin A2', 'Alginate Powder'};
  double _km = 20;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final wide = MediaQuery.of(context).size.width > 980;

    return Scaffold(
      appBar: AppBar(title: Text('newRequest.title'.tr())),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 90),
              child: wide
                  ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LEFT: form
                  Expanded(child: _buildForm(theme)),
                  const SizedBox(width: 24),
                  // RIGHT: map
                  Expanded(child: _buildMap(theme)),
                ],
              )
                  : ListView(
                children: [
                  _buildForm(theme),
                  const SizedBox(height: 16),
                  _buildMap(theme, aspect: 16 / 9),
                ],
              ),
            ),

            // sticky post button
            Positioned(
              left: 0,
              right: 0,
              bottom: 16,
              child: Center(
                child: FilledButton.icon(
                  onPressed: _post,
                  icon: const Icon(Icons.send),
                  label: Text('newRequest.post'.tr()),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    shape: const StadiumBorder(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('newRequest.selectMaterials'.tr(),
            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _materials.map((m) {
            final sel = _selected.contains(m);
            return FilterChip(
              selected: sel,
              label: Text(m),
              onSelected: (_) {
                setState(() {
                  sel ? _selected.remove(m) : _selected.add(m);
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 28),
        Row(
          children: [
            Text('newRequest.maxDistance'.tr()),
            const SizedBox(width: 16),
            Expanded(
              child: Slider(
                value: _km,
                min: 1,
                max: 50,
                divisions: 49,
                label: '${_km.round()} km',
                onChanged: (v) => setState(() => _km = v),
              ),
            ),
            const SizedBox(width: 12),
            Text('${_km.round()} km', style: theme.textTheme.bodyMedium),
          ],
        ),
      ],
    );
  }

  Widget _buildMap(ThemeData theme, {double? aspect}) {
    final map = ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: FlutterMap(
        options: MapOptions(
          initialCenter: _dest,
          initialZoom: 12,
          onTap: (_, latLng) => setState(() => _dest = latLng),
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),
          CircleLayer(circles: [
            CircleMarker(
              point: _dest,
              color: theme.colorScheme.primary.withOpacity(.18),
              borderColor: theme.colorScheme.primary.withOpacity(.45),
              borderStrokeWidth: 2,
              radius: _km * 1000, // meters
            ),
          ]),
          MarkerLayer(markers: [
            Marker(
              width: 40,
              height: 40,
              point: _dest,
              child: const Icon(Icons.location_on, size: 40, color: Colors.redAccent),
            ),
          ]),
        ],
      ),
    );

    if (aspect != null) {
      return AspectRatio(aspectRatio: aspect, child: map);
    }
    return SizedBox(height: 420, child: map);
  }

  void _post() {
    // 👉 Keep your existing “post request” behavior here.
    // If you already had code to create a request, call it with:
    // - materials: _selected.toList()
    // - destination: _dest.latitude / _dest.longitude
    // - distanceKm: _km
    //
    // e.g.
    // ref.read(repoProvider).createRequest(
    //   materials: _selected.toList(),
    //   lat: _dest.latitude,
    //   lng: _dest.longitude,
    //   radiusKm: _km.round(),
    // );
    // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('snack.requestPosted'.tr())));
    // context.go('/requests');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('snack.requestPosted'.tr())),
    );
    context.pop(); // or navigate where you like
  }
}
