import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class SupplierHomeScreen extends ConsumerWidget {
  const SupplierHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text('supplier.home.title'.tr()),
        actions: appActions(
          context,
          ref,
          includeInbox: true,
          includeMap: true,
          includeChat: true,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Tile(
            icon: Icons.list_alt_outlined,
            title: 'supplier.rfq.title'.tr(),
            subtitle: 'supplier.rfq.subtitle'.tr(),
            onTap: () => context.push('/supplier/rfq'),
          ),
          const SizedBox(height: 12),
          _Tile(
            icon: Icons.inbox_outlined,
            title: 'inbox.title'.tr(),
            subtitle: 'supplier.inbox.subtitle'.tr(),
            onTap: () => context.push('/requests?mine=1'),
          ),
          const SizedBox(height: 12),
          // TODO: Custom supplies
          // _Tile(
          //   icon: Icons.storefront_outlined,
          //   title: 'supplier.catalog.title'.tr(),
          //   subtitle: 'supplier.catalog.subtitle'.tr(),
          //   onTap: () {},
          // ),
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