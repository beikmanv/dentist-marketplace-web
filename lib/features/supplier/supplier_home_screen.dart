import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Reuse your role switcher
import '../auth/role_gate.dart' show showRoleSelectorSheet;

class SupplierHomeScreen extends ConsumerWidget {
  const SupplierHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supplier'),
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
            icon: Icons.list_alt_outlined,
            title: 'RFQ Feed',
            subtitle: 'Open materials requests to bid on',
            onTap: () => context.push('/supplier/rfq'),
          ),
          const SizedBox(height: 12),
          _Tile(
            icon: Icons.inbox_outlined,
            title: 'Requests Inbox',
            subtitle: 'Accepted and in-progress orders',
            onTap: () => context.push('/requests'),
          ),
          const SizedBox(height: 12),
          _Tile(
            icon: Icons.storefront_outlined,
            title: 'Catalog (Coming Soon)',
            subtitle: 'Manage items, prices, availability',
            onTap: () {},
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