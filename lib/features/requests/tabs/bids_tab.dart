import 'package:dental_marketplace_models/models/bid.dart';
import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_models/models/user.dart';
import 'package:dental_marketplace_mvp/core/i18n.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/user_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/bid_item.dart';
import 'package:dental_marketplace_mvp/providers/bid_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class BidsTab extends ConsumerWidget {
  const BidsTab({super.key, required this.r, required this.recipientId});
  final BaseRequest r;
  final String? recipientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        final isDentist = u.role == UserRole.dentist;

        // Watch bids for the current item
        final bids = ref.watch(bidForRequestProvider(r.id, r.kind));

        return bids.when(
          data: (bids) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    Text(
                      t('detail.bids'),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 8),
                    if (recipientId != null)
                      UserDependentBuilder(
                        userId: recipientId!,
                        onUserFound: (u) => Chip(
                          label: Text(
                            '${t('detail.accepted')}: ${u.profile.name}',
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (bids == null || bids.isEmpty) Text('detail.noBidsYet'.tr()),
                for (final Bid b in bids ?? [])
                  r.kind == RequestKind.labwork
                      ? LabworkBidItem(
                          b: b,
                          isDentist: isDentist,
                          currentUserId: u.id,
                          r: r as LabworkRequest,
                        )
                      : MaterialsBidItem(
                          b: b,
                          isDentist: isDentist,
                          currentUserId: u.id,
                          r: r as MaterialsRequest,
                        ),
                if ((u.role == UserRole.supplier &&
                        r.status == MaterialsStatus.requested &&
                        recipientId == null) ||
                    (u.role == UserRole.lab &&
                        r.status == LabworkStatus.requested &&
                        recipientId == u.id))
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: _BidComposer(r: r, currentUser: u),
                  ),
              ],
            );
          },
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, st) =>
              Scaffold(body: Center(child: Text('common.error'.tr()))),
        );
      },
    );
  }
}

class _BidComposer extends ConsumerStatefulWidget {
  const _BidComposer({required this.r, required this.currentUser});
  final BaseRequest r;
  final User currentUser;

  @override
  ConsumerState<_BidComposer> createState() => _BidComposerState();
}

class _BidComposerState extends ConsumerState<_BidComposer> {
  final priceCtrl = TextEditingController();
  final etaCtrl = TextEditingController(text: '2');

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 160,
          child: TextField(
            controller: priceCtrl,
            decoration: InputDecoration(
              labelText: 'bid.price'.tr(),
              prefixText: '\$',
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 140,
          child: TextField(
            controller: etaCtrl,
            decoration: InputDecoration(
              labelText: 'bid.eta'.tr(),
              suffixText: 'h',
            ),
            keyboardType: const TextInputType.numberWithOptions(),
          ),
        ),
        const SizedBox(width: 8),
        FilledButton(
          onPressed: () async {
            final price = double.tryParse(priceCtrl.text);

            if (price == null) {
              if (context.mounted) {
                showSnackBar(context, 'Enter a valid price');
              }
              return;
            }

            final etaHours = int.tryParse(etaCtrl.text);

            if (etaHours == null) {
              if (context.mounted) {
                showSnackBar(context, 'Enter a valid ETA');
              }
              return;
            }

            await _submitBid(
              context: context,
              ref: ref,
              senderId: widget.currentUser.id,
              requestId: widget.r.id,
              price: price,
              etaHours: etaHours,
            );
          },
          child: Text(t('action.send')),
        ),
      ],
    );
  }

  Future<void> _submitBid({
    required BuildContext context,
    required WidgetRef ref,
    required String senderId,
    required String requestId,
    required double price,
    required int etaHours,
  }) async {
    final controller = ref.read(bidControllerProvider.notifier);

    try {
      await controller.submitBid(
        senderId: senderId,
        requestId: requestId,
        requestKind: widget.r.kind,
        subunitPrice: (price * 100).ceil(),
        pickupEtaHours: etaHours,
        currency: 'usd',
      );

      if (context.mounted) {
        final backTo = GoRouterState.of(context).uri.toString();
        context.replaceNamed(
          'request::Detail',
          pathParameters: {'id': requestId, 'requestKind': widget.r.kind.name},
          queryParameters: {'tab': 'bids', 'requestKind': widget.r.kind.name},
          extra: {'backTo': backTo},
        );
      }
    } catch (e) {
      if (context.mounted) showSnackBar(context, '$e');
    }
  }
}
