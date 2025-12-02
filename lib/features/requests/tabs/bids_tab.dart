import 'package:dental_marketplace_models/models/bid.dart';
import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_models/models/user.dart';
import 'package:dental_marketplace_mvp/core/i18n.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/user_dependent_builder.dart';
import 'package:dental_marketplace_mvp/providers/bid_providers.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class BidsTab extends ConsumerWidget {
  const BidsTab({super.key, required this.r});
  final MaterialsRequest r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        final isDentist = u.role == UserRole.dentist;

        final requestAsync = ref.watch(materialsRequestByIdProvider(r.id));

        return requestAsync.when(
          data: (request) {
            if (request == null) {
              return Scaffold(
                body: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 72,
                        color: Colors.redAccent,
                      ),
                      const SizedBox(height: 12),
                      Text('requestsBoard.noRequestsYet'.tr()),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => context.go('/'),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                ),
              );
            }

            // Watch bids for the current item
            final bids = ref.watch(bidForMaterialsRequestProvider(request.id));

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
                        if (request.recipientId != null)
                          UserDependentBuilder(
                            userId: request.recipientId!,
                            onUserFound: (u) => Chip(
                              label: Text(
                                '${t('detail.accepted')}: ${u.profile.name}',
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (bids == null || bids.isEmpty)
                      Text('detail.noBidsYet'.tr()),
                    for (final Bid b in bids ?? [])
                      BidItem(b: b, isDentist: isDentist, currentUserId: u.id),
                    if (u.role == UserRole.supplier &&
                        request.status == MaterialsStatus.requested &&
                        request.recipientId == null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: _BidComposer(r: request, currentUser: u),
                      ),
                  ],
                );
              },
              loading: () => const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              ),
              error: (e, st) =>
                  Scaffold(body: Center(child: Text('Error: $e'))),
            );
          },
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
        );
      },
    );
  }
}

class _BidComposer extends ConsumerStatefulWidget {
  const _BidComposer({required this.r, required this.currentUser});
  final MaterialsRequest r;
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
        subunitPrice: (price * 100).ceil(),
        pickupEtaHours: etaHours,
        currency: "usd",
      );

      if (context.mounted) {
        final backTo = GoRouterState.of(context).uri.toString();
        context.replace(
          '/request/materials/$requestId',
          extra: {'backTo': backTo},
        );
      }
    } catch (e) {
      if (context.mounted) showSnackBar(context, '$e');
    }
  }
}

class BidItem extends ConsumerWidget {
  final Bid b;
  final bool isDentist;
  final String currentUserId;

  const BidItem({
    super.key,
    required this.b,
    required this.isDentist,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return UserDependentBuilder(
      userId: b.senderId,
      onUserFound: (u) {
        final requestAsync = ref.watch(
          materialsRequestByIdProvider(b.requestId),
        );

        return requestAsync.when(
          data: (request) {
            if (request == null) {
              return const SizedBox.shrink();
            }

            DateFormat dateTimeFormat = DateFormat.yMMMMEEEEd(
              Localizations.localeOf(context).toString(),
            ).add_Hm();

            return ListTile(
              leading: const Icon(Icons.local_shipping),
              title: Text(b.senderId == currentUserId ? 'You' : u.name),
              subtitle: Text(
                '${NumberFormat.simpleCurrency(name: b.currency.toUpperCase(), locale: context.locale.languageCode).format(b.subunitPrice / 100)} • Delivered by ${dateTimeFormat.format(b.dueAt.toLocal())} • ${dateTimeFormat.format(b.createdAt!.toLocal())}',
              ),
              trailing: isDentist && request.recipientId == null
                  ? FilledButton(
                      onPressed: () async {
                        await _acceptBid(
                          ref,
                          context,
                          b.id,
                          b.requestId,
                          b.senderId,
                        );
                      },
                      child: Text(t('action.accept')),
                    )
                  : (request.recipientId == b.senderId
                        ? const Icon(Icons.verified, color: Colors.green)
                        : const SizedBox.shrink()),
            );
          },
          error: (_, _) => const SizedBox.shrink(),
          loading: () => const SizedBox.shrink(),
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
      );

      if (context.mounted) {
        showSnackBar(context, 'detail.accepted'.tr());
      }
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, '$e');
      }
    }
  }
}
