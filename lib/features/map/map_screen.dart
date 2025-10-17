import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../core/providers.dart';
import '../../data/models.dart';

class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final center = const LatLng(36.2021, 36.1600); // Hatay
    final users = ref.watch(repoProvider).users;
    final labs = users.where((u) => u.role == Role.lab).toList();
    final suppliers = users.where((u) => u.role == Role.supplier).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Map — Hatay')),
      body: FlutterMap(
        options: MapOptions(initialCenter: center, initialZoom: 12),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),
          MarkerLayer(
            markers: [
              ...labs.map((l) => Marker(
                point: l.location, width: 36, height: 36,
                child: const Icon(Icons.biotech, size: 32),
              )),
              ...suppliers.map((s) => Marker(
                point: s.location, width: 36, height: 36,
                child: const Icon(Icons.store, size: 32),
              )),
            ],
          ),
        ],
      ),
    );
  }
}
