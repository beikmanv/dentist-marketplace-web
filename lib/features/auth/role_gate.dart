import 'package:easy_localization/easy_localization.dart';
import '../../core/app_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../data/models.dart';

/// RoleGate:
/// - If unauthenticated → /auth
/// - If authenticated → route by Firestore-backed `Role`
///   dentist    → /dentist/home
///   supplier   → /supplier/home
///   lab        → /laboratory/home
class RoleGate extends ConsumerWidget {
  const RoleGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);

    // Defer navigation to after first frame to avoid setState during build.
    // (Removed navigation block)

    // Lightweight placeholder with current identity (if any)
    return Scaffold(
      appBar: AppBar(
        title: Text('role.selectTitle'.tr()),
        actions: appActions(
          context,
          ref,
          includeInbox: false,
          includeMap: false,
          includeChat: false,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (me != null) ...[
              Text('role.welcome'.tr(args: [me.name])),
              const SizedBox(height: 8),
              _RoleBadge(role: me.role),
              const SizedBox(height: 12),
              Text(
                tr('auth.redirecting'),
                style: const TextStyle(color: Colors.black54),
              ),
            ] else ...[
              const CircularProgressIndicator(),
              const SizedBox(height: 12),
              Text('auth.redirecting'.tr()),
            ],
          ],
        ),
      ),
    );
  }
}

/// Global role "selector" sheet:
/// In the Firebase version, role is defined by the account's Firestore `/users/{uid}.role`.
/// This sheet now serves as a quick navigation helper only (no role mutation).
Future<void> showRoleSelectorSheet(BuildContext context, WidgetRef ref) async {
  final me = ref.read(currentUserProvider);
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
          if (me == null)
            ListTile(
              leading: const Icon(Icons.login),
              title: Text('auth.title'.tr()),
              subtitle: Text('auth.signInToChooseRole'.tr()),
              onTap: () {
                Navigator.pop(context);
                context.go('/auth');
              },
            )
          else ...[
            ListTile(
              leading: const Icon(Icons.medical_services),
              title: Text('role.dentist'.tr()),
              onTap: () {
                Navigator.pop(context);
                context.go('/dentist/home');
              },
            ),
            ListTile(
              leading: const Icon(Icons.local_shipping),
              title: Text('role.supplier'.tr()),
              onTap: () {
                Navigator.pop(context);
                context.go('/supplier/home');
              },
            ),
            ListTile(
              leading: const Icon(Icons.biotech),
              title: Text('role.lab'.tr()),
              onTap: () {
                Navigator.pop(context);
                context.go('/laboratory/home');
              },
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Roles are tied to your account. To test another role, sign in with a different test account.',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
          ],
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}

class _RoleBadge extends StatelessWidget {
  final Role role;
  const _RoleBadge({required this.role});

  @override
  Widget build(BuildContext context) {
    final (icon, label) = switch (role) {
      Role.dentist => (Icons.medical_services, 'role.dentist'.tr()),
      Role.supplier => (Icons.local_shipping, 'role.supplier'.tr()),
      Role.lab => (Icons.biotech, 'role.lab'.tr()),
    };
    return Chip(avatar: Icon(icon), label: Text(label));
  }
}