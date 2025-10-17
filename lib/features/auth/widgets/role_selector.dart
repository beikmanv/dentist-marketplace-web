import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../data/models.dart';

class RoleSelector {
  static void show(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.medical_services),
              title: const Text('Dentist'),
              onTap: () {
                _applyRole(ref, Role.dentist);
                Navigator.pop(context);
                context.go('/dentist/home');
              },
            ),
            ListTile(
              leading: const Icon(Icons.local_shipping),
              title: const Text('Supplier'),
              onTap: () {
                _applyRole(ref, Role.supplier);
                Navigator.pop(context);
                context.go('/supplier/home');
              },
            ),
            ListTile(
              leading: const Icon(Icons.biotech),
              title: const Text('Laboratory'),
              onTap: () {
                _applyRole(ref, Role.lab);
                Navigator.pop(context);
                context.go('/laboratory/home');
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  /// 🔁 Internal helper to update user's role
  static void _applyRole(WidgetRef ref, Role role) {
    final u = ref.read(currentUserProvider);
    if (u == null) return;
    ref.read(currentUserProvider.notifier).state = AppUser(
      id: u.id,
      name: u.name,
      role: role,
      location: u.location,
      rating: u.rating,
      about: u.about,
    );
  }
}
