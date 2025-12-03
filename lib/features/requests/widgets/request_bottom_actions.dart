import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_detail_bottom_sheet.dart';
import 'package:dental_marketplace_mvp/providers/bid_providers.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LabworkRequestBottomActions extends ConsumerWidget {
  const LabworkRequestBottomActions({super.key, required this.r});
  final LabworkRequest r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        final isDentist = u.role == UserRole.dentist;
        final isLab = u.role == UserRole.lab;

        final bool canMarkCompleted =
            (isDentist || isLab) &&
            r.senderId == u.id &&
            r.status == LabworkStatus.ready;

        // Lab can Accept/Decline if this request directly targets this lab
        final bool canLabDecide =
            isLab &&
            r.status == LabworkStatus.requested &&
            r.recipientId == u.id;

        return BottomAppBar(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                FilledButton.tonal(
                  onPressed: () =>
                      context.goNamed(
                      'request::Detail',
                      pathParameters: {'id': r.id, 'requestKind': r.kind.name},
                      queryParameters: {'tab': 'chat'},
                    ),
                  child: Text('action.chat'.tr()),
                ),
                const Spacer(),

                // --- Dentist mark completed ---
                if (canMarkCompleted)
                  FilledButton(
                    onPressed: () async {
                      await _updateRequest(
                        ref,
                        context,
                        r.id,
                        LabworkStatus.delivered,
                        'action.completed'.tr(),
                      );
                    },
                    child: Text('action.markCompleted'.tr()),
                  ),

                // --- Lab accept/decline for direct-targeted requests ---
                if (canLabDecide)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FilledButton(
                        onPressed: () async {
                          await _updateRequest(
                            ref,
                            context,
                            r.id,
                            LabworkStatus.backlog,
                            'action.accept'.tr(),
                          );
                        },
                        child: Text('action.accept'.tr()),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.tonal(
                        onPressed: () async {
                          await _updateRequest(
                            ref,
                            context,
                            r.id,
                            LabworkStatus.rejected,
                            'action.decline'.tr(),
                          );
                        },
                        child: Text('action.decline'.tr()),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _updateRequest(
    WidgetRef ref,
    BuildContext context,
    String requestId,
    LabworkStatus status,
    String successMsg,
  ) async {
    final controller = ref.read(labworkRequestControllerProvider.notifier);

    try {
      await controller.updateLabworkStatus(id: requestId, status: status);

      if (context.mounted) {
        showSnackBar(context, successMsg);
      }
    } catch (e, st) {
      debugPrint('❌ Labwork request update failed: $e\n$st');
      if (context.mounted) {
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }

  Future<void> _submitBid(
    WidgetRef ref,
    BuildContext context,
    String senderId,
    String requestId,
    double price,
    int etaHours,
    String? note,
  ) async {
    final controller = ref.read(bidControllerProvider.notifier);

    try {
      await controller.submitBid(
        senderId: senderId,
        requestId: requestId,
        requestKind: RequestKind.labwork,
        subunitPrice: (price * 100).ceil(),
        pickupEtaHours: etaHours,
        currency: 'usd',
        note: note,
      );

      if (context.mounted) {
        showSnackBar(context, 'snack.bidSent'.tr());
      }
    } catch (e, st) {
      debugPrint('❌ Submit bid failed: $e\n$st');
      if (context.mounted) {
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }
}

class MaterialsRequestBottomActions extends ConsumerWidget {
  const MaterialsRequestBottomActions({super.key, required this.r});
  final MaterialsRequest r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        final isDentist = u.role == UserRole.dentist;
        final isSupplier = u.role == UserRole.supplier;

        final bool canMarkCompleted =
            isDentist &&
            r.senderId == u.id &&
            r.status == MaterialsStatus.delivered;

        // Supplier can Bid (offer price) when it's an open labwork request (no specific lab targeted)
        final bool canSupplierBid =
            isSupplier &&
            r.status == MaterialsStatus.requested &&
            (r.recipientId == null || r.recipientId!.isEmpty);

        return BottomAppBar(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                if (r.recipientId != null && r.recipientId!.isNotEmpty) ...[
                  FilledButton.tonal(
                    onPressed: () => context.goNamed(
                      'request::Detail',
                      pathParameters: {'id': r.id, 'requestKind': r.kind.name},
                      queryParameters: {'c': 1},
                    ),
                    child: Text('action.chat'.tr()),
                  ),
                  const Spacer(),
                ],

                if (canSupplierBid)
                  FilledButton.icon(
                    icon: const Icon(Icons.local_offer),
                    label: Text('action.offerPrice'.tr()),
                    onPressed: () async {
                      FocusScope.of(context).unfocus();
                      final priceCtrl = TextEditingController();
                      final etaCtrl = TextEditingController(text: '24');
                      final noteCtrl = TextEditingController();

                      final confirmed = await showModalBottomSheet<bool>(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) => RequestDetailBottomSheet(
                          priceCtrl: priceCtrl,
                          etaCtrl: etaCtrl,
                          noteCtrl: noteCtrl,
                        ).build(context),
                      );

                      if (confirmed == true) {
                        final price = double.tryParse(priceCtrl.text.trim());
                        final eta = int.tryParse(etaCtrl.text.trim());
                        final note = noteCtrl.text.trim();

                        if (price == null || eta == null) {
                          if (context.mounted) {
                            showSnackBar(context, 'common.invalidInput'.tr());
                          }
                          return;
                        }

                        if (context.mounted) {
                          await _submitBid(
                            ref,
                            context,
                            r.id,
                            u.id,
                            price,
                            eta,
                            note,
                          );
                        }
                      }
                    },
                  ),

                // --- Dentist mark completed ---
                if (canMarkCompleted)
                  FilledButton(
                    onPressed: () async {
                      await _updateRequest(
                        ref,
                        context,
                        r.id,
                        MaterialsStatus.completed,
                        'action.completed'.tr(),
                      );
                    },
                    child: Text('action.markCompleted'.tr()),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _updateRequest(
    WidgetRef ref,
    BuildContext context,
    String requestId,
    MaterialsStatus status,
    String successMsg,
  ) async {
    final controller = ref.read(materialsRequestControllerProvider.notifier);

    try {
      await controller.updateMaterialsStatus(id: requestId, status: status);

      if (context.mounted) {
        showSnackBar(context, successMsg);
      }
    } catch (e, st) {
      debugPrint('❌ Materials request update failed: $e\n$st');
      if (context.mounted) {
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }

  Future<void> _submitBid(
    WidgetRef ref,
    BuildContext context,
    String senderId,
    String requestId,
    double price,
    int etaHours,
    String? note,
  ) async {
    final controller = ref.read(bidControllerProvider.notifier);

    try {
      await controller.submitBid(
        senderId: senderId,
        requestId: requestId,
        requestKind: RequestKind.materials,
        subunitPrice: (price * 100).ceil(),
        pickupEtaHours: etaHours,
        currency: 'usd',
        note: note,
      );

      if (context.mounted) {
        showSnackBar(context, 'snack.bidSent'.tr());
      }
    } catch (e, st) {
      debugPrint('❌ Submit bid failed: $e\n$st');
      if (context.mounted) {
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }
}
