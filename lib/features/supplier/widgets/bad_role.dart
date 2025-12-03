import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/role_gate.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BadRole extends ConsumerWidget {
  const BadRole({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text('supplier.rfq.title'.tr()),
        actions: appActions(
          context,
          ref,
          includeInbox: true,
          includeMap: true,
          includeChat: true,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.store_mall_directory_outlined, size: 48),
              const SizedBox(height: 12),
              Text(
                // Use existing generic inbox empty key if available
                'inbox.empty'.tr(),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text('supplier.badRole'.tr(), textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton.icon(
                icon: const Icon(Icons.switch_account),
                onPressed: () => showRoleSelectorSheet(context, ref),
                label: Text('action.switchRole'.tr()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
