import 'package:dental_marketplace_models/models/bid.dart';
import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/user_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/features/supplier/widgets/bad_role.dart';
import 'package:dental_marketplace_mvp/providers/bid_providers.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/utils/date_time_apis.dart';
import 'package:dental_marketplace_mvp/utils/int_apis.dart';
import 'package:dental_marketplace_mvp/utils/map_apis.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class RfqDetailSupplier extends ConsumerStatefulWidget {
  const RfqDetailSupplier({super.key, required this.requestId});
  final String requestId;

  @override
  ConsumerState<RfqDetailSupplier> createState() => _RfqDetailSupplierState();
}

class _RfqDetailSupplierState extends ConsumerState<RfqDetailSupplier> {
  final priceCtrl = TextEditingController();
  final etaCtrl = TextEditingController(text: '2');

  @override
  void dispose() {
    priceCtrl.dispose();
    etaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        if (u.role != UserRole.supplier) {
          return BadRole();
        }

        final requestAsync = ref.watch(
          materialsRequestByIdProvider(widget.requestId),
        );

        return requestAsync.when(
          data: (r) {
            if (r == null) {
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
            final bidsAsync = ref.watch(bidForRequestProvider(r.id, r.kind));

            return bidsAsync.when(
              data: (bids) {
                final created = r.createdAt.toLocalFull(context);

                final myBid = bids
                    ?.where((b) => b.senderId == u.id)
                    .toList()
                    .firstOrNull;

                final items = r.materials!.isNotEmpty
                    ? r.materials!.map((e) => e.itemName.tr(context)).join(', ')
                    : '—';

                return Scaffold(
                  appBar: AppBar(
                    title: Text(
                      'detail.bids'.tr(),
                    ), // keep concise & translated
                    actions: appActions(
                      context,
                      ref,
                      includeInbox: true,
                      includeMap: true,
                      includeChat: true,
                    ),
                  ),
                  body: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      ListTile(
                        leading: const Icon(Icons.inventory_2_outlined),
                        title: Text(items),
                        subtitle: Text(
                          '${'detail.radius'.tr()} ${r.catchmentAreaKm.toStringAsFixed(2)} km • $created',
                        ),
                        trailing: IconButton(
                          tooltip: 'detail.openShared'.tr(),
                          icon: const Icon(Icons.open_in_new),
                          onPressed: () {
                            final backTo = GoRouterState.of(
                              context,
                            ).uri.toString();
                            context.pushNamed(
                              'request::Detail',
                              pathParameters: {
                                'id': r.id,
                                'requestKind': r.kind.name,
                              },
                              extra: {'backTo': backTo},
                            );
                          },
                        ),
                      ),
                      const Divider(height: 24),

                      if (myBid != null)
                        Card(
                          child: ListTile(
                            leading: const Icon(Icons.verified_outlined),
                            title: Text(
                              '${'bid.current'.tr()}: ${myBid.subunitPrice.toPrice(context, myBid.currency)}',
                            ),
                            subtitle: Text(
                              '${'bid.eta'.tr()}: ${r.requestedAt.add(myBid.deadline).toLocalFull(context)}',
                            ),
                          ),
                        ),

                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: priceCtrl,
                              decoration: InputDecoration(
                                labelText: 'bid.price'.tr(),
                                prefixText: '\$',
                              ),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 140,
                            child: TextField(
                              controller: etaCtrl,
                              decoration: InputDecoration(
                                labelText: 'bid.eta'.tr(),
                                suffixText: 'h',
                              ),
                              keyboardType:
                                  const TextInputType.numberWithOptions(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        icon: const Icon(Icons.send),
                        label: Text('action.send'.tr()),
                        onPressed: () async {
                          final price = double.tryParse(priceCtrl.text);

                          if (price == null) {
                            if (context.mounted) {
                              showSnackBar(context, 'bid.enterValidPrice'.tr());
                            }
                            return;
                          }

                          final etaHours = int.tryParse(etaCtrl.text);

                          if (etaHours == null) {
                            if (context.mounted) {
                              showSnackBar(context, 'bid.enterValidEta'.tr());
                            }
                            return;
                          }

                          await _submitBid(
                            context: context,
                            ref: ref,
                            senderId: u.id,
                            requestId: r.id,
                            price: price,
                            etaHours: etaHours,
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'detail.bids'.tr(),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),

                      for (final Bid b in bids ?? [])
                        UserDependentBuilder(
                          userId: b.senderId,
                          onUserFound: (sender) => Card(
                            child: ListTile(
                              leading: const Icon(
                                Icons.local_shipping_outlined,
                              ),
                              title: Text(
                                '${b.subunitPrice.toPrice(context, b.currency)} • ${'bid.eta'.tr()} ${r.requestedAt.add(b.deadline).toLocal()}',
                              ),
                              subtitle: Text(
                                b.senderId == u.id
                                    ? 'common.you'.tr()
                                    : sender.profile.name,
                              ),
                              trailing: (r.recipientId == b.senderId)
                                  ? const Icon(
                                      Icons.verified,
                                      color: Colors.green,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
              loading: () => const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              ),
              error: (e, st) =>
                  Scaffold(body: Center(child: Text('common.error'.tr()))),
            );
          },
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, st) =>
              Scaffold(body: Center(child: Text('common.error'.tr()))),
        );
      },
      onUnAuthenticated: () => SignInPrompt(title: 'supplier.rfq.title'.tr()),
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
        requestKind: RequestKind.materials,
        subunitPrice: (price * 100).ceil(),
        pickupEtaHours: etaHours,
        currency: 'usd',
      );

      if (context.mounted) {
        final backTo = GoRouterState.of(context).uri.toString();
        context.replaceNamed(
          'request::Detail',
          pathParameters: {
            'id': requestId,
            'requestKind': RequestKind.materials.name,
          },
          extra: {'backTo': backTo},
        );
      }
    } catch (e) {
      debugPrint('$e');
      if (context.mounted) showSnackBar(context, 'common.error'.tr());
    }
  }
}
