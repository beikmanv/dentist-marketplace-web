import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../core/providers.dart';
import '../../data/models.dart';

class RoleGate extends ConsumerWidget {
  const RoleGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Role'),
        actions: [
          // ⬅️ this is the missing top-right switch button
          IconButton(
            tooltip: 'Switch role',
            icon: const Icon(Icons.swap_horiz),
            onPressed: () => _showRoleSelector(context, ref),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (me != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text('Welcome, ${me.name}'),
              ),
            _RoleButton(
              icon: Icons.medical_services,
              label: 'Dentist',
              onTap: () => _applyRoleAndGo(ref, Role.dentist, context),
            ),
            const SizedBox(height: 12),
            _RoleButton(
              icon: Icons.biotech,
              label: 'Laboratory',
              onTap: () => _applyRoleAndGo(ref, Role.lab, context),
            ),
            const SizedBox(height: 12),
            _RoleButton(
              icon: Icons.local_shipping,
              label: 'Supplier',
              onTap: () => _applyRoleAndGo(ref, Role.supplier, context),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable bottom sheet with 3 roles (the nice popup)
  void _showRoleSelector(BuildContext context, WidgetRef ref) {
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
                _applyRoleAndGo(ref, Role.dentist, context);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.local_shipping),
              title: const Text('Supplier'),
              onTap: () {
                _applyRoleAndGo(ref, Role.supplier, context);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.biotech),
              title: const Text('Laboratory'),
              onTap: () {
                _applyRoleAndGo(ref, Role.lab, context);
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // Update the current user’s role and navigate to the correct home
  void _applyRoleAndGo(WidgetRef ref, Role role, BuildContext context) {
    final user = ref.read(currentUserProvider);
    if (user == null) {
      // create a minimal default if somehow not signed in yet (Hatay as default)
      ref.read(currentUserProvider.notifier).state = AppUser(
        id: 'temp',
        name: 'User',
        role: role,
        location: LatLng(36.2021, 36.1600),
      );
    } else {
      ref.read(currentUserProvider.notifier).state = AppUser(
        id: user.id,
        name: user.name,
        role: role,
        location: user.location,
        rating: user.rating,
        about: user.about,
      );
    }

    switch (role) {
      case Role.dentist:
        context.go('/dentist/home');
        break;
      case Role.supplier:
        context.go('/supplier/home');
        break;
      case Role.lab:
        context.go('/laboratory/home');
        break;
    }
  }
}

class _RoleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _RoleButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Icon(icon),
      label: Text(label),
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}

Future<void> showRoleSelectorSheet(BuildContext context, WidgetRef ref) async {
  void apply(Role role) {
    final user = ref.read(currentUserProvider);
    // Update current user's role while preserving existing fields when present
    ref.read(currentUserProvider.notifier).state = AppUser(
      id: user?.id ?? 'temp',
      name: user?.name ?? 'User',
      role: role,
      location: user?.location ?? const LatLng(36.2021, 36.1600),
      rating: user?.rating ?? 0,
      about: user?.about,
    );

    // Navigate to the appropriate home
    switch (role) {
      case Role.dentist:
        context.go('/dentist/home');
        break;
      case Role.supplier:
        context.go('/supplier/home');
        break;
      case Role.lab:
        context.go('/laboratory/home');
        break;
    }
  }

  await showModalBottomSheet(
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
              Navigator.pop(context);
              apply(Role.dentist);
            },
          ),
          ListTile(
            leading: const Icon(Icons.local_shipping),
            title: const Text('Supplier'),
            onTap: () {
              Navigator.pop(context);
              apply(Role.supplier);
            },
          ),
          ListTile(
            leading: const Icon(Icons.biotech),
            title: const Text('Laboratory'),
            onTap: () {
              Navigator.pop(context);
              apply(Role.lab);
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}

