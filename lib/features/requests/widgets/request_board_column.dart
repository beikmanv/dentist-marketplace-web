import 'dart:math';

import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/providers/request_item_providers.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_board_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestBoardColumn extends ConsumerWidget {
  const RequestBoardColumn({
    super.key,
    required this.status,
    required this.items,
    required this.currentUser,
  });

  final RequestStatus status;
  final List<RequestItem> items;
  final AppUser currentUser;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double screenWidth = min(MediaQuery.sizeOf(context).width, 1280);
    final double columnWidth = max(screenWidth / 5, 386);

    return DragTarget<RequestItem>(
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
    RequestItem item,
  ) async {
    if (item.status == status) {
      return;
    }

    final controller = ref.read(requestItemControllerProvider.notifier);

    try {
      await controller.updateItemStatus(item, status, currentUser);

      if (context.mounted) {
        _showSnackBar(context, 'Request updated!');
      }
    } catch (e) {
      if (context.mounted) {
        _showSnackBar(context, 'Error updating request: $e');
      }
    }
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _RequestBoardColumnHeader extends StatelessWidget {
  const _RequestBoardColumnHeader({required this.status});

  final RequestStatus status;

  @override
  Widget build(BuildContext context) {
    return Text(
      status.name.toUpperCase(),
      style: DefaultTextStyle.of(context).style.apply(fontSizeFactor: 2.0),
    );
  }
}

class _RequestBoardList extends StatelessWidget {
  const _RequestBoardList({required this.items});

  final List<RequestItem> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) => RequestBoardItem(item: items[i]),
    );
  }
}
