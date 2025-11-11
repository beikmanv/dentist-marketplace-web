import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/request_item_providers.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/empty_inbox.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/new_request_sheet.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_inbox_item.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestsInboxScreen extends ConsumerWidget {
  const RequestsInboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authUserAsync = ref.watch(authControllerProvider);

    return authUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return SignInPrompt(title: 'requestsInbox.title'.tr());
        }

        // Watch grouped requests for the current user
        final itemsAsync = ref.watch(requestItemsProvider(currentUser));

        return itemsAsync.when(
          data: (items) {
            if (currentUser.role == Role.dentist) {
              return Scaffold(
                appBar: AppBar(
                  title: Text('requestsInbox.title'.tr()),
                  actions: appActions(context, ref),
                ),
                floatingActionButton: NewRequestSheet(),
                body: items.isEmpty
                    ? EmptyInbox(user: currentUser)
                    : ListView.separated(
                        padding: const EdgeInsets.all(12),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, i) =>
                            RequestInboxItem(r: items[i], user: currentUser),
                      ),
              );
            }

            return Scaffold(
              appBar: AppBar(
                title: Text('requestsInbox.title'.tr()),
                actions: appActions(context, ref),
              ),
              body: items.isEmpty
                  ? Center(child: Text('requestsInbox.noRequestsYet'.tr()))
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, i) =>
                          RequestInboxItem(r: items[i], user: currentUser),
                    ),
            );
          },
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
    );
  }
}
