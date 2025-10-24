import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// reuse your existing role switcher helper
import '../auth/role_gate.dart' show showRoleSelectorSheet;

class LabHomeScreen extends ConsumerWidget {
  const LabHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laboratory'),
        actions: [
          IconButton(
            tooltip: 'Switch role',
            icon: const Icon(Icons.switch_account_outlined),
            onPressed: () => showRoleSelectorSheet(context, ref),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Tile(
            icon: Icons.inbox_outlined,
            title: 'Requests Inbox',
            subtitle: 'View lab requests assigned to you or nearby',
            onTap: () => context.push('/requests'),
          ),
          const SizedBox(height: 12),
          _Tile(
            icon: Icons.view_kanban_outlined,
            title: 'Cases (Coming Soon)',
            subtitle: 'Pipeline: Pickup → Design → Production → Ready',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _Tile(
            icon: Icons.badge_outlined,
            title: 'Profile',
            subtitle: 'Public page, gallery, price list',
            onTap: () => context.push('/laboratory/profile'),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}