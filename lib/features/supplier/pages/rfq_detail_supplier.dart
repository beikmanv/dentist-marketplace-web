import 'package:dental_marketplace_models/models/bid.dart';
import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/role_gate.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/user_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/providers/bid_providers.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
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
  final etaCtrl = TextEditingController(text: '2h');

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
          return Scaffold(
            appBar: AppBar(
              title: const Text('RFQ Feed'),
              actions: appActions(
                context,
                ref,
                includeInbox: true,
                includeMap: true,
                includeChat: true,
              ),
            ),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.store_mall_directory_outlined, size: 48),
                    const SizedBox(height: 12),
                    Text(
                      // Use existing generic inbox empty key if available
                      'inbox.empty'.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Sign in as a Supplier (or switch role) to see open RFQs near you.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      icon: const Icon(Icons.switch_account),
                      onPressed: () => showRoleSelectorSheet(context, ref),
                      label: const Text('Switch role'),
                    ),
                  ],
                ),
              ),
            ),
          );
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
            final bidsAsync = ref.watch(bidForMaterialsRequestProvider(r.id));

            return bidsAsync.when(
              data: (bids) {
                DateFormat dateTimeFormat = DateFormat.yMMMMEEEEd(
                  Localizations.localeOf(context).toString(),
                ).add_Hm();
                final created = dateTimeFormat.format(r.createdAt.toLocal());

                final myBid = bids?.where((b) => b.senderId == u.id).toList();

                final items = r.materials!.isNotEmpty
                    ? r.materials!.map((e) => e.itemName).join(', ')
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
                          'Radius ${r.catchmentAreaKm.toStringAsFixed(2)} km • $created',
                        ),
                        trailing: IconButton(
                          tooltip: 'Open shared detail',
                          icon: const Icon(Icons.open_in_new),
                          onPressed: () {
                            final backTo = GoRouterState.of(
                              context,
                            ).uri.toString();
                            context.push(
                              '/request/materials/${r.id}',
                              extra: {'backTo': backTo},
                            );
                          },
                        ),
                      ),
                      const Divider(height: 24),

                      if (myBid?.firstOrNull != null)
                        Card(
                          child: ListTile(
                            leading: const Icon(Icons.verified_outlined),
                            title: Text(
                              'Your current bid: ${NumberFormat.simpleCurrency(name: myBid!.first.currency.toUpperCase(), locale: context.locale.languageCode).format(myBid.first.subunitPrice / 100)}',
                            ),
                            subtitle: Text(
                              'ETA ${dateTimeFormat.format(myBid.first.dueAt.toLocal())}',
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
                                '${NumberFormat.simpleCurrency(name: myBid!.first.currency.toUpperCase(), locale: context.locale.languageCode).format(myBid.first.subunitPrice / 100)} • ${'bid.eta'.tr()} ${dateTimeFormat.format(b.dueAt.toLocal())}',
                              ),
                              subtitle: Text(
                                b.senderId == u.id
                                    ? 'You'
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
                  Scaffold(body: Center(child: Text('Error: $e'))),
            );
          },
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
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
        subunitPrice: (price * 100).ceil(),
        pickupEtaHours: etaHours,
        currency: "usd",
      );

      if (context.mounted) {
        final backTo = GoRouterState.of(context).uri.toString();
        context.replace('/request/materials/$requestId', extra: {'backTo': backTo});
      }
    } catch (e) {
      if (context.mounted) showSnackBar(context, '$e');
    }
  }
}
