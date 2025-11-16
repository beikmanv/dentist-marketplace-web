import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/bid_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/request_item_providers.dart';
import 'package:dental_marketplace_mvp/features/chat/chat_dialog.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_detail_bottom_sheet.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestBottomActions extends ConsumerWidget {
  const RequestBottomActions({super.key, required this.r});
  final RequestItem r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authUserAsync = ref.watch(authControllerProvider);

    return authUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) return const SizedBox.shrink();

        final isDentist = currentUser.role == Role.dentist;
        final isLab = currentUser.role == Role.lab;

        final bool canMarkCompleted =
            isDentist &&
            r.dentist.id == currentUser.id &&
            r.status == RequestStatus.delivered;

        // Lab can Accept/Decline if this request directly targets this lab
        final bool canLabDecide =
            isLab &&
            r.type == RequestType.labwork &&
            r.status == RequestStatus.requested &&
            r.target?.id == currentUser.id;

        // Lab can Bid (offer price) when it's an open labwork request (no specific lab targeted)
        final bool canLabBid =
            isLab &&
            r.type == RequestType.labwork &&
            r.status == RequestStatus.requested &&
            (r.target?.id == null || r.target!.id.isEmpty);

        return BottomAppBar(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                FilledButton.tonal(
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => ChatDialog(requestId: r.id),
                  ),
                  child: Text('action.chat'.tr()),
                ),
                const Spacer(),

                // --- Lab bid (offer price) ---
                if (canLabBid)
                  FilledButton.icon(
                    icon: const Icon(Icons.local_offer),
                    label: Text('labs.offerPrice'.tr()),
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
                          await _submitLabBid(
                            ref,
                            context,
                            r,
                            currentUser,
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
                      await _updateRequest(ref, context, r, currentUser, RequestStatus.completed, 'action.completed'.tr());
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
                          await _updateRequest(ref, context, r, currentUser, RequestStatus.accepted, 'action.accept'.tr());
                        },
                        child: Text('action.accept'.tr()),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.tonal(
                        onPressed: () async {
                          await _updateRequest(ref, context, r, currentUser, RequestStatus.cancelled, 'action.decline'.tr());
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
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
    );
  }


  Future<void> _updateRequest(
    WidgetRef ref,
    BuildContext context,
    RequestItem item,
    AppUser currentUser,
    RequestStatus status,
    String successMsg
  ) async {
    final controller = ref.read(requestItemControllerProvider.notifier);

    try {
      await controller.updateItemStatus(
        item,
        status,
        currentUser,
      );

      if (context.mounted) {
        showSnackBar(context, successMsg);
      }
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, e.toString());
      }
    }
  }

  Future<void> _submitLabBid(
    WidgetRef ref,
    BuildContext context,
    RequestItem item,
    AppUser labUser,
    double price,
    int etaHours,
    String? note,
  ) async {
    final controller = ref.read(bidControllerProvider.notifier);

    try {
      await controller.submitLabBid(
        item: item,
        labUser: labUser,
        price: price,
        etaHours: etaHours,
        note: note,
      );

      if (context.mounted) {
        showSnackBar(context, 'snack.bidSent'.tr());
      }
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, 'Error submitting lab bid: $e');
      }
    }
  }
}