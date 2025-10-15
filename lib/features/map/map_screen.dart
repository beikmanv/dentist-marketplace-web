import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Map packages
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

// App data
import '../../core/providers.dart';   // repoProvider, currentUserProvider
import '../../data/models.dart';      // Role, User, RequestItem

class MapScreen extends ConsumerWidget {
  final String requestId;
  const MapScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final r = repo.requests.firstWhere((e) => e.id == requestId);
    final dentist = repo.users.firstWhere((u) => u.id == r.dentistId);

    // If accepted, show supplier/lab; else show nearby suppliers as demo
    final markers = <Marker>[
      Marker(
        point: dentist.location,
        width: 40,
        height: 40,
        child: const Icon(Icons.home, size: 36, color: Colors.blue),
      ),
    ];

    if (r.acceptedSupplierId != null) {
      final s = repo.users.firstWhere((u) => u.id == r.acceptedSupplierId);
      markers.add(Marker(point: s.location, width: 40, height: 40, child: const Icon(Icons.local_shipping, size: 36, color: Colors.green)));
    } else {
      for (final u in repo.users.where((u) => u.role != Role.dentist)) {
        markers.add(Marker(point: u.location, width: 30, height: 30, child: const Icon(Icons.place)));
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Live Map (Demo)')),
      body: FlutterMap(
        options: MapOptions(initialCenter: dentist.location, initialZoom: 12),
        children: [
          TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.example.app'),
          MarkerLayer(markers: markers),
        ],
      ),
    );
  }
}