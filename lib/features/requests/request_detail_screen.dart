import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/request_item_providers.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/bids_tab.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/details_tab.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/files_tab.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_app_bar.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_bottom_actions.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/chat_tab.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RequestDetailScreen extends ConsumerWidget {
  final String requestId;
  const RequestDetailScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authUserAsync = ref.watch(authControllerProvider);

    return authUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return SignInPrompt(title: 'detail.tabs.title'.tr());
        }

        // Watch requests for the current user
        final requestItem = ref.watch(requestItemById(requestId));

        return requestItem.when(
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

            final extra = GoRouterState.of(context).extra;
            final String? backTo = (extra is Map && extra['backTo'] is String)
                ? extra['backTo'] as String
                : null;

            return DefaultTabController(
              length: 4,
              child: Scaffold(
                appBar: RequestAppBar(r: r, backTo: backTo),
                bottomNavigationBar: RequestBottomActions(r: r),
                body: TabBarView(
                  children: [
                    DetailsTab(r: r),
                    BidsTab(r: r),
                    ChatTab(r: r),
                    const FilesTab(),
                  ],
                ),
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
