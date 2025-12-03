import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/user.dart';
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// RoleGate:
/// - If unauthenticated → /auth
/// - If authenticated → route by Firestore-backed `Role`
///   dentist    → /dentist/home
///   supplier   → /supplier/home
///   lab        → /lab/home
class RoleGate extends ConsumerWidget {
  const RoleGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) => _AuthRoleGate(u: u),
      onUnAuthenticated: () => _UnauthRoleGate(),
    );
  }
}

class _UnauthRoleGate extends ConsumerWidget {
  const _UnauthRoleGate();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.pushReplacement('/auth');
    });

    return Scaffold(
      appBar: AppBar(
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
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text('auth.redirecting'.tr()),
          ],
        ),
      ),
    );
  }
}

class _AuthRoleGate extends ConsumerWidget {
  final User u;
  const _AuthRoleGate({required this.u});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.pushReplacement('/${u.role.name}/home');
    });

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
            Text('role.welcome'.tr(namedArgs: {'name': u.name})),
            const SizedBox(height: 8),
            _RoleBadge(role: u.role),
            const SizedBox(height: 12),
            Text(
              tr('auth.redirecting'),
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

class SelectorSheetChild extends ConsumerWidget {
  const SelectorSheetChild({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) => _AuthSelectorSheetChild(u.id),
      onUnAuthenticated: () => _UnauthSelectorSheetChild(),
    );
  }
}

class _UnauthSelectorSheetChild extends StatelessWidget {
  const _UnauthSelectorSheetChild();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: const Icon(Icons.login),
          title: Text('auth.title'.tr()),
          subtitle: Text('auth.signInToChooseRole'.tr()),
          onTap: () {
            Navigator.pop(context);
            context.go('/auth');
          },
        ),
      ],
    );
  }
}

class _AuthSelectorSheetChild extends ConsumerWidget {
  final String uid;

  const _AuthSelectorSheetChild(this.uid);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: const Icon(Icons.medical_services),
          title: Text('role.dentist'.tr()),
          onTap: () async => await switchRole(context: context, ref: ref, role: UserRole.dentist),
        ),
        ListTile(
          leading: const Icon(Icons.local_shipping),
          title: Text('role.supplier'.tr()),
          onTap: () async => await switchRole(context: context, ref: ref, role: UserRole.supplier),
        ),
        ListTile(
          leading: const Icon(Icons.biotech),
          title: Text('role.lab'.tr()),
          onTap: () async => await switchRole(context: context, ref: ref, role: UserRole.lab),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            'Roles are tied to your account. To test another role, sign in with a different test account.',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ),

        const SizedBox(height: 8),
      ],
    );
  }

  Future<void> switchRole({
    required BuildContext context,
    required WidgetRef ref,
    required UserRole role,
  }) async {
    try {
      await ref
          .read(userControllerProvider.notifier)
          .switchRole(id: uid, role: role);

      if (context.mounted) {
        context.replace('/${role.name}/home');
      }
    } catch (e) {
      if (context.mounted) showSnackBar(context, '$e');
    }
  }
}

/// Global role "selector" sheet:
/// In the Firebase version, role is defined by the account's Firestore `/users/{uid}.role`.
/// This sheet now serves as a quick navigation helper only (no role mutation).
Future<void> showRoleSelectorSheet(BuildContext context, WidgetRef ref) async {
  await showModalBottomSheet(
    context: context,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => SafeArea(child: SelectorSheetChild()),
  );
}

class _RoleBadge extends StatelessWidget {
  final UserRole role;
  const _RoleBadge({required this.role});

  @override
  Widget build(BuildContext context) {
    final (icon, label) = switch (role) {
      UserRole.dentist => (Icons.medical_services, 'role.dentist'.tr()),
      UserRole.supplier => (Icons.local_shipping, 'role.supplier'.tr()),
      UserRole.lab => (Icons.biotech, 'role.lab'.tr()),
    };
    return Chip(avatar: Icon(icon), label: Text(label));
  }
}
