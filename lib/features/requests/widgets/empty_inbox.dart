import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/models/material_item.dart';
import 'package:dental_marketplace_mvp/data/providers/request_item_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class EmptyInbox extends ConsumerWidget {
  final AppUser user;

  const EmptyInbox({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'requestsInbox.noRequestsYet'.tr(),
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall?.copyWith(color: Colors.redAccent),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () async {
                  await _requestMaterialDemo(ref, context, user);
                },
                icon: const Icon(Icons.bolt),
                label: Text('requestsInbox.createDemoRequest'.tr()),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => context.push('/material/new'),
                icon: const Icon(Icons.shopping_bag_outlined),
                label: Text('requestsInbox.materialOrder'.tr()),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => context.push('/labs'),
                icon: const Icon(Icons.biotech_outlined),
                label: Text('requestsInbox.requestLaboratory'.tr()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _requestMaterialDemo(
    WidgetRef ref,
    BuildContext context,
    AppUser user,
  ) async {
    if (user.role != Role.dentist) {
      return;
    }

    final controller = ref.read(requestItemControllerProvider.notifier);
    final materials = [MaterialItem('demo-gi-cement', 'Glass Ionomer Cement')];

    try {
      final id = await controller.requestMaterials(
        materials: materials,
        dentistUser: user,
        maxDistanceKm: 20.0,
      );

      if (context.mounted) {
        final backTo = GoRouterState.of(context).uri.toString();
        context.push('/request/$id', extra: {'backTo': backTo});
      }
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, '$e');
      }
    }
  }
}
