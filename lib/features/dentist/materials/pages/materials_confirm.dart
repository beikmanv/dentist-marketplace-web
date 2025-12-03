import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/user.dart';
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/dentist/widgets/cart_row.dart';
import 'package:dental_marketplace_mvp/features/dentist/widgets/catchment_area.dart';
import 'package:dental_marketplace_mvp/features/dentist/widgets/distance_selection.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/providers/material_providers.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/utils/map_apis.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

const _hatay = LatLng(36.2021, 36.1600);

class MaterialsConfirm extends ConsumerStatefulWidget {
  const MaterialsConfirm({super.key});

  @override
  ConsumerState<MaterialsConfirm> createState() => _MaterialsConfirmState();
}

class _MaterialsConfirmState extends ConsumerState<MaterialsConfirm> {
  double maxDistanceKm = 20;
  LatLng destination = _hatay;
  bool submitting = false;

  @override
  Widget build(BuildContext context) {
    final orders = ref.watch(materialOrderControllerProvider);

    return AuthDependentBuilder(
      onAuthenticated: (u) {
        return Scaffold(
          appBar: AppBar(
            title: Text('materials.confirm.title'.tr()),
            actions: appActions(
              context,
              ref,
              includeInbox: true,
              includeMap: true,
              includeChat: true,
            ),
          ),
          body: orders.isEmpty
              ? Center(child: Text('materials.confirm.empty'.tr()))
              : Column(
                  children: [
                    DistanceSelection(
                      maxDistanceKm: maxDistanceKm,
                      onSelect: updateDistance,
                    ),

                    Expanded(
                      child: Column(
                        children: [
                          CatchmentArea(
                            destination: destination,
                            onTap: updateDestination,
                          ),
                          const SizedBox(height: 12),
                          // Cart list
                          Expanded(
                            flex: 1,
                            child: ListView.separated(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                              itemCount: orders.entries.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 8),
                              itemBuilder: (_, i) {
                                final m = orders.entries.toList()[i];
                                final MapEntry(key: k, value: v) = m;
                                return CartRow(
                                  title: v.itemName.tr(context),
                                  subtitle: Text(v.skuName.tr(context)),
                                  quantity: v.quantity,
                                  onMinus: v.quantity == 1
                                      ? null
                                      : () => reduce(v.itemId, v.skuId),
                                  onPlus: () => increase(v.itemId, v.skuId),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

          // Confirm / Post button
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: FilledButton.icon(
                icon: submitting
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.send),
                label: Text('materials.confirm.post'.tr()),
                onPressed: submitting
                    ? null
                    : () async => await _handleSubmit(context, u),
              ),
            ),
          ),
        );
      },
      onUnAuthenticated: () =>
          SignInPrompt(title: 'materials.confirm.title'.tr()),
    );
  }

  void increase(String itemId, String skuId) => ref
      .read(materialOrderControllerProvider.notifier)
      .increaseQuantity(itemId, skuId);

  void reduce(String itemId, String skuId) => ref
      .read(materialOrderControllerProvider.notifier)
      .reduceQuantity(itemId, skuId);

  void updateDestination(LatLng latLng) => setState(() => destination = latLng);

  void updateDistance(double distance) =>
      setState(() => maxDistanceKm = distance);

  Future<void> _handleSubmit(BuildContext context, User u) async {
    final items = ref.read(materialOrderControllerProvider);

    if (items.isEmpty) {
      return;
    }

    setState(() => submitting = true);

    final controller = ref.read(materialsRequestControllerProvider.notifier);

    try {
      debugPrint('Sending request for user: ${u.id}');

      final id = await controller.requestMaterials(
        senderId: u.id,
        materials: items.values.toList(),
        maxDistanceKm: maxDistanceKm,
        destination: destination,
      );

      await Future.delayed(const Duration(seconds: 3));

      ref.read(materialOrderControllerProvider.notifier).clearOrders();

      if (context.mounted) {
        setState(() => submitting = false);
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
        setState(() => submitting = false);
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }
}
