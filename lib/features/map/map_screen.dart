import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/profile.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final center = const LatLng(36.2021, 36.1600); // Hatay
    final labs = ref.watch(labsProvider);
    final suppliers = ref.watch(suppliersProvider);

    final labsList = labs.value ?? [];
    final suppliersList = suppliers.value ?? [];

    final users = [...labsList, ...suppliersList];

    final loading = labs.isLoading || suppliers.isLoading;
    final error = labs.hasError ? labs.error : suppliers.error;

    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (error != null) {
      return Scaffold(body: Center(child: Text('Error: $error')));
    }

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
            markers: users.map(
              (u) => Marker(
                point: u.profile.location?.toLatLng() ?? istanbul.toLatLng(),
                width: 36,
                height: 36,
                child: Icon(
                  u.role == UserRole.lab ? Icons.biotech : Icons.store,
                  size: 32,
                ),
              ),
            ).toList(),
          ),
        ],
      ),
    );
  }
}
