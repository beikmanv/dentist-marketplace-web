import 'dart:math';

import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_models/models/user.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_board_item.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestBoardColumn extends ConsumerWidget {
  const RequestBoardColumn({
    super.key,
    required this.status,
    required this.items,
    required this.currentUser,
  });

  final Enum status;
  final List<BaseRequest> items;
  final User currentUser;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double screenWidth = min(MediaQuery.sizeOf(context).width, 1280);
    final double columnWidth = max(screenWidth / 5, 386);

    return DragTarget<BaseRequest>(
      builder: (context, candidateItems, rejectedItems) {
        final bool highlighted = candidateItems.isNotEmpty;

        return Container(
          width: columnWidth,
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: highlighted
                ? Colors.blueAccent.shade100.withAlpha(128)
                : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: highlighted
                  ? Colors.blueAccent.shade200.withAlpha(128)
                  : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _RequestBoardColumnHeader(status: status),
              const SizedBox(height: 8),
              Expanded(child: _RequestBoardList(items: items)),
            ],
          ),
        );
      },
      onAcceptWithDetails: (details) async {
        await _handleItemDrop(ref, context, details.data);
      },
    );
  }

  Future<void> _handleItemDrop(
    WidgetRef ref,
    BuildContext context,
    BaseRequest item,
  ) async {
    if (item.status == status) {
      return;
    }
    switch (item.kind) {
      case RequestKind.materials:
        final controller = ref.read(
          materialsRequestControllerProvider.notifier,
        );

        try {
          await controller.updateMaterialsStatus(
            id: item.id,
            status: status as MaterialsStatus,
          );

          if (context.mounted) {
            showSnackBar(context, 'Request updated!');
          }
        } catch (e) {
          if (context.mounted) {
            showSnackBar(context, 'Error updating request: $e');
          }
        }
      case RequestKind.labwork:
        final controller = ref.read(labworkRequestControllerProvider.notifier);

        try {
          await controller.updateLabworkStatus(
            id: item.id,
            status: status as LabworkStatus,
          );

          if (context.mounted) {
            showSnackBar(context, 'Request updated!');
          }
        } catch (e) {
          if (context.mounted) {
            showSnackBar(context, 'Error updating request: $e');
          }
        }
    }
  }
}

class _RequestBoardColumnHeader extends StatelessWidget {
  const _RequestBoardColumnHeader({required this.status});

  final Enum status;

  @override
  Widget build(BuildContext context) {
    return Text(
      'status.${status.name}'.tr().toUpperCase(),
      style: DefaultTextStyle.of(context).style.apply(fontSizeFactor: 2.0),
    );
  }
}

class _RequestBoardList extends StatelessWidget {
  const _RequestBoardList({required this.items});

  final List<BaseRequest> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, i) => RequestBoardItem(item: items[i]),
    );
  }
}
