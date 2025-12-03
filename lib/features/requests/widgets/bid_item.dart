import 'package:dental_marketplace_models/models/bid.dart';
import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_mvp/core/i18n.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/user_dependent_builder.dart';
import 'package:dental_marketplace_mvp/providers/bid_providers.dart';
import 'package:dental_marketplace_mvp/utils/date_time_apis.dart';
import 'package:dental_marketplace_mvp/utils/int_apis.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LabworkBidItem extends ConsumerWidget {
  final Bid b;
  final bool isDentist;
  final String currentUserId;
  final LabworkRequest r;

  const LabworkBidItem({
    super.key,
    required this.b,
    required this.isDentist,
    required this.currentUserId,
    required this.r,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return UserDependentBuilder(
      userId: b.senderId,
      onUserFound: (u) {
        final dueAt = r.requestedAt.add(b.deadline);

        return ListTile(
          leading: const Icon(Icons.local_shipping),
          title: Text(b.senderId == currentUserId ? 'You' : u.name),
          subtitle: Text(
            '${b.subunitPrice.toPrice(context, b.currency)} • ${'bid.deliveredBy'.tr(namedArgs: {"date": dueAt.toLocalFullDate(context)})} • ${'bid.sentAt'.tr(namedArgs: {"date": b.createdAt!.toLocalFullDate(context)})},',
          ),
          trailing: isDentist
              ? FilledButton(
                  onPressed: () async {
                    await _acceptBid(
                      ref,
                      context,
                      b.id,
                      b.senderId,
                      b.requestId,
                    );
                  },
                  child: Text(t('action.accept')),
                )
              : (r.recipientId == b.senderId
                    ? const Icon(Icons.verified, color: Colors.green)
                    : const SizedBox.shrink()),
        );
      },
    );
  }

  Future<void> _acceptBid(
    WidgetRef ref,
    BuildContext context,
    String bidId,
    String senderId,
    String requestId,
  ) async {
    final controller = ref.read(bidControllerProvider.notifier);

    try {
      await controller.updateBid(
        id: bidId,
        status: BidStatus.accepted,
        senderId: senderId,
        requestId: requestId,
        requestKind: RequestKind.labwork,
      );

      if (context.mounted) {
        showSnackBar(context, 'detail.accepted'.tr());
      }
    } catch (e, st) {
      debugPrint('Accept bid failed: $e\n$st');
      if (context.mounted) {
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }
}

class MaterialsBidItem extends ConsumerWidget {
  final Bid b;
  final bool isDentist;
  final String currentUserId;
  final MaterialsRequest r;

  const MaterialsBidItem({
    super.key,
    required this.b,
    required this.isDentist,
    required this.currentUserId,
    required this.r,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return UserDependentBuilder(
      userId: b.senderId,
      onUserFound: (u) {
        final dueAt = r.requestedAt.add(b.deadline);

        return ListTile(
          leading: const Icon(Icons.local_shipping),
          title: Text(b.senderId == currentUserId ? 'You' : u.name),
          subtitle: Text(
            '${b.subunitPrice.toPrice(context, b.currency)} • ${'bid.deliveredBy'.tr(namedArgs: {"date": dueAt.toLocalFullDate(context)})} • ${'bid.sentAt'.tr(namedArgs: {"date": b.createdAt!.toLocalFullDate(context)})},',
          ),
          trailing: isDentist && r.recipientId == null
              ? FilledButton(
                  onPressed: () async {
                    await _acceptBid(
                      ref,
                      context,
                      b.id,
                      b.senderId,
                      b.requestId,
                    );
                  },
                  child: Text(t('action.accept')),
                )
              : (r.recipientId == b.senderId
                    ? const Icon(Icons.verified, color: Colors.green)
                    : const SizedBox.shrink()),
        );
      },
    );
  }

  Future<void> _acceptBid(
    WidgetRef ref,
    BuildContext context,
    String bidId,
    String senderId,
    String requestId,
  ) async {
    final controller = ref.read(bidControllerProvider.notifier);

    try {
      await controller.updateBid(
        id: bidId,
        status: BidStatus.accepted,
        senderId: senderId,
        requestId: requestId,
        requestKind: RequestKind.materials,
      );

      if (context.mounted) {
        showSnackBar(context, 'detail.accepted'.tr());
        context.replaceNamed(
          'request::Detail',
          pathParameters: {
            'id': requestId,
            'requestKind': RequestKind.materials.name,
          },
          queryParameters: {
            'tab': 'detail'
          }
        );
      }
    } catch (e, st) {
      debugPrint('Accept bid failed: $e\n$st');
      if (context.mounted) {
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }
}
