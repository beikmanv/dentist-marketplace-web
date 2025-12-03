import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/user_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/features/supplier/widgets/bad_role.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/utils/date_time_apis.dart';
import 'package:dental_marketplace_mvp/utils/map_apis.dart';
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
          return BadRole();
        }

        final itemsAsync = ref.watch(openMaterialsRequestsProvider);

        return itemsAsync.when(
          data: (open) {

            return Scaffold(
              appBar: AppBar(
                title: Text('supplier.rfq.title'.tr()),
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
                        final created = r.createdAt.toLocalFullDate(context);
                        final items = r.materials!.isNotEmpty
                            ? r.materials!.map((e) => e.itemName.tr(context)).join(', ')
                            : '—';

                        return UserDependentBuilder(
                          userId: r.senderId,
                          onUserFound: (dentist) => Card(
                            child: ListTile(
                              leading: const Icon(Icons.inventory_2_outlined),
                              title: Text(items),
                              subtitle: Text(
                                '${'role.dentist'.tr()}: ${dentist.profile.name} • $created • ${r.catchmentAreaKm.toStringAsFixed(0)} km',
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
                                context.pushNamed(
                                  'request::Detail',
                                  pathParameters: {
                                    'id': r.id,
                                    'requestKind': r.kind.name
                                  },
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
          error: (e, st) => Scaffold(body: Center(child: Text('common.error'.tr()))),
        );
      },
      onUnAuthenticated: () => SignInPrompt(title: 'supplier.rfq.title'.tr()),
    );
  }
}
