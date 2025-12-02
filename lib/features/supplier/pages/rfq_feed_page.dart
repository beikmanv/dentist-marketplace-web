import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/role_gate.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/user_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class RfqFeedPage extends ConsumerWidget {
  const RfqFeedPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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

        final itemsAsync = ref.watch(openMaterialsRequestsProvider);

        return itemsAsync.when(
          data: (open) {
            DateFormat dateTimeFormat = DateFormat.yMMMMEEEEd(
              Localizations.localeOf(context).toString(),
            ).add_Hm();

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
              body: open == null || open.isEmpty
                  ? Center(child: Text('inbox.empty'.tr()))
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: open.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, i) {
                        final r = open[i];
                        final created = dateTimeFormat.format(
                          r.createdAt.toLocal(),
                        );
                        final items = r.materials!.isNotEmpty
                            ? r.materials!.map((e) => e.itemName).join(', ')
                            : '—';

                        return UserDependentBuilder(
                          userId: r.senderId,
                          onUserFound: (dentist) => Card(
                            child: ListTile(
                              leading: const Icon(Icons.inventory_2_outlined),
                              title: Text(items),
                              subtitle: Text(
                                '${'Dentist'.tr()}: ${dentist.profile.name} • $created • ${r.catchmentAreaKm.toStringAsFixed(0)} km',
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                // Supplier bid page
                                context.push('/supplier/rfq/${r.id}');
                              },
                              onLongPress: () {
                                // Quick open shared request detail
                                final backTo = GoRouterState.of(
                                  context,
                                ).uri.toString();
                                context.push(
                                  '/request/${r.id}',
                                  extra: {'backTo': backTo},
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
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
}
