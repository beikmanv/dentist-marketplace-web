import 'package:easy_localization/easy_localization.dart';
import '../../core/app_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../core/providers.dart';
import '../../data/models.dart';

// ---------- RoleGate ----------
class RoleGate extends ConsumerWidget {
  const RoleGate({super.key});

  // Keep this as a class method (not a local function), so it's always in scope
  void _applyRoleAndGo(WidgetRef ref, Role role, BuildContext context) {
    final user = ref.read(currentUserProvider);

    // If no user yet, create a minimal default
    ref.read(currentUserProvider.notifier).state = AppUser(
      id: user?.id ?? 'temp',
      name: user?.name ?? 'User',
      role: role,
      location: user?.location ?? const LatLng(36.2021, 36.1600),
      rating: user?.rating ?? 0,
      about: user?.about,
    );

    switch (role) {
      case Role.dentist:
        context.go('/dentist/home');
        break;
      case Role.supplier:
        context.go('/supplier/home');
        break;
      case Role.lab:
        context.go('/laboratory/home'); // lab user’s own dashboard
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('role.selectTitle'.tr()),
        actions: appActions(
          context,
          ref,
          includeInbox: true,
          includeMap: true,
          includeChat: true,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (me != null)
              const SizedBox(height: 8),
            if (me != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text('${'role.welcome'.tr()} ${me.name}'),
              ),
            _RoleButton(
              icon: Icons.medical_services,
              label: 'role.dentist'.tr(),
              onTap: () => _applyRoleAndGo(ref, Role.dentist, context),
            ),
            const SizedBox(height: 12),
            _RoleButton(
              icon: Icons.biotech,
              label: 'role.lab'.tr(),
              onTap: () => _applyRoleAndGo(ref, Role.lab, context),
            ),
            const SizedBox(height: 12),
            _RoleButton(
              icon: Icons.local_shipping,
              label: 'role.supplier'.tr(),
              onTap: () => _applyRoleAndGo(ref, Role.supplier, context),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- Global bottom sheet (keep this once, reuse everywhere) ----------
Future<void> showRoleSelectorSheet(BuildContext context, WidgetRef ref) async {
  void apply(Role role) {
    final user = ref.read(currentUserProvider);
    ref.read(currentUserProvider.notifier).state = AppUser(
      id: user?.id ?? 'temp',
      name: user?.name ?? 'User',
      role: role,
      location: user?.location ?? const LatLng(36.2021, 36.1600),
      rating: user?.rating ?? 0,
      about: user?.about,
    );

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
            title: Text('role.dentist'.tr()),
            onTap: () { Navigator.pop(context); apply(Role.dentist); },
          ),
          ListTile(
            leading: const Icon(Icons.local_shipping),
            title: Text('role.supplier'.tr()),
            onTap: () { Navigator.pop(context); apply(Role.supplier); },
          ),
          ListTile(
            leading: const Icon(Icons.biotech),
            title: Text('role.lab'.tr()),
            onTap: () { Navigator.pop(context); apply(Role.lab); },
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}

// ---------- Small reusable button widget (must be top-level class) ----------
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