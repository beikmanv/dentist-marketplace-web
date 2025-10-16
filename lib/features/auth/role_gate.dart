// lib/features/auth/role_gate.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';                        // ✅ needed for LatLng

import '../../core/providers.dart';
import '../../data/models.dart';

import '../dentist/dentist_home_screen.dart';
import '../supplier/supplier_home_screen.dart';
import '../lab/lab_home_screen.dart';

class RoleGate extends ConsumerWidget {
  const RoleGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Choose Role')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _RoleBtn('Dentist', () {
              ref.read(currentUserProvider.notifier).state = const AppUser(
                id: 'dent1', name: 'Dr. Demo', role: Role.dentist,
                location: LatLng(36.2021, 36.1600), // Hatay (Antakya) ✅
              );
            }),
            _RoleBtn('Supplier', () {
              ref.read(currentUserProvider.notifier).state = const AppUser(
                id: 'supp1', name: 'Supplier Demo', role: Role.supplier,
                location: LatLng(36.2021, 36.1600),
              );
            }),
            _RoleBtn('Laboratory', () {
              ref.read(currentUserProvider.notifier).state = const AppUser(
                id: 'lab1', name: 'Lab Demo', role: Role.lab,
                location: LatLng(36.2021, 36.1600),
              );
            }),
          ],
        ),
      );
    }

    switch (user.role) {
      case Role.dentist:  return const DentistHomeScreen();
      case Role.supplier: return const SupplierHomeScreen();
      case Role.lab:      return const LabHomeScreen();
    }
  }
}

class _RoleBtn extends StatelessWidget {
  final String label; final VoidCallback onTap;
  const _RoleBtn(this.label, this.onTap, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: ElevatedButton(onPressed: onTap, child: Text(label)),
  );
}
