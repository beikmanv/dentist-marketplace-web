import 'dart:core';
import 'dart:math';

import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/providers/app_user_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestBoardItem extends ConsumerWidget {
  const RequestBoardItem({super.key, required this.item});
  final RequestItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dentistAsync = ref.watch(appUserById(item.dentistId));
    final String shortId = item.id.substring(0, 6);
    final GlobalKey draggableKey = GlobalKey();

    return dentistAsync.when(
      data: (dentist) {
        if (dentist == null) return const SizedBox.shrink();

        return LongPressDraggable<RequestItem>(
          data: item,
          dragAnchorStrategy: pointerDragAnchorStrategy,
          feedback: DraggingRequestBoardItem(
            dragKey: draggableKey,
            shortId: shortId,
            dentistName: dentist.name,
          ),
          child: RequestBoardItemContent(
            shortId: shortId,
            dentistName: dentist.name,
          ),
        );
      },
      loading: () => Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: $e')),
    );
  }
}

class DraggingRequestBoardItem extends StatelessWidget {
  const DraggingRequestBoardItem({
    super.key,
    required this.dragKey,
    required this.shortId,
    this.dentistName,
  });

  final GlobalKey dragKey;
  final String shortId;
  final String? dentistName;

  @override
  Widget build(BuildContext context) {
    return FractionalTranslation(
      translation: const Offset(-0.5, -0.5),
      child: ClipRRect(
        key: dragKey,
        borderRadius: BorderRadius.circular(12),
        child: Opacity(
          opacity: 0.85,
          child: RequestBoardItemContent(
            shortId: shortId,
            dentistName: dentistName,
          ),
        ),
      ),
    );
  }
}

class RequestBoardItemContent extends StatelessWidget {
  const RequestBoardItemContent({
    super.key,
    required this.shortId,
    this.dentistName,
  });
  final String shortId;
  final String? dentistName;

  @override
  Widget build(BuildContext context) {
    double width = min(MediaQuery.sizeOf(context).width, 1280) / 5;
    double height = min(MediaQuery.sizeOf(context).height, 960) / 3;

    return SizedBox(
      width: width,
      height: height,
      child: Card(
        child: ListTile(
          title: Text(shortId),
          subtitle: dentistName != null ? Text(dentistName!) : null,
        ),
      ),
    );
  }
}
