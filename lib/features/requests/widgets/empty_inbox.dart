import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/user.dart';
import 'package:dental_marketplace_models/models/material.dart' as m;
import 'package:dental_marketplace_mvp/providers/material_providers.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

const _hatay = LatLng(36.2021, 36.1600);

class EmptyInbox extends ConsumerWidget {
  final User user;

  const EmptyInbox({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materialsAsync = ref.read(materialsProvider);

    return materialsAsync.when(
      data: (materials) {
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
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.redAccent,
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () async {
                      await _requestMaterialDemo(
                        ref,
                        context,
                        user,
                        materials[0],
                      );
                    },
                    icon: const Icon(Icons.bolt),
                    label: Text('requestsInbox.createDemoRequest'.tr()),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => context.push('/materials/new'),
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
      },
      error: (_, _) => SizedBox.shrink(),
      loading: () => SizedBox.shrink(),
    );
  }

  Future<void> _requestMaterialDemo(
    WidgetRef ref,
    BuildContext context,
    User user,
    m.Material material,
  ) async {
    if (user.role != UserRole.dentist) {
      return;
    }

    final controller = ref.read(materialsRequestControllerProvider.notifier);
    final materials = [
      m.MaterialOrder(
        itemId: material.id,
        itemName: material.name,
        skuId: material.skus[0].skuId,
        skuName: material.skus[0].name,
        quantity: 2,
      ),
    ];

    try {
      final id = await controller.requestMaterials(
        materials: materials,
        senderId: user.id,
        maxDistanceKm: 20.0,
        destination: _hatay,
      );

      if (context.mounted) {
        final backTo = GoRouterState.of(context).uri.toString();
        context.replaceNamed(
          'request::Detail',
          pathParameters: {
            'id': id,
            'requestKind': RequestKind.materials.name,
          },
          extra: {'backTo': backTo},
        );
      }
    } catch (e, st) {
      debugPrint('requestMaterials failed: $e\n$st');
      if (context.mounted) {
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }
}
