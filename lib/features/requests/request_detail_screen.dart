import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/bids_tab.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/details_tab.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/files_tab.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_app_bar.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_bottom_actions.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/chat_tab.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

const tabMap = {
  'detail': 0,
  'bids': 1,
  'chat': 2,
  'files': 3
};

class RequestDetailScreen extends ConsumerWidget {
  final String requestId;
  final String requestKind;
  final String? tab;

  const RequestDetailScreen({
    super.key,
    required this.requestId,
    required this.requestKind,
    required this.tab,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        final extra = GoRouterState.of(context).extra;
        final String? backTo = (extra is Map && extra['backTo'] is String)
            ? extra['backTo'] as String
            : null;
        final reqKind = RequestKind.values
            .where((k) => k.name == requestKind)
            .firstOrNull;

        if (reqKind == null) {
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

        final initalIndex = tab == null ? 0 : tabMap[tab] ?? 0;

        switch (reqKind) {
          case RequestKind.labwork:
            final labworkReqAsync = ref.watch(
              labworkRequestByIdProvider(requestId),
            );

            return labworkReqAsync.when(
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

                return DefaultTabController(
                  length: 4,
                  initialIndex: initalIndex,
                  child: Scaffold(
                    appBar: LabworkRequestAppBar(
                      r: r,
                      userRole: u.role,
                      backTo: backTo,
                    ),
                    bottomNavigationBar: LabworkRequestBottomActions(r: r),
                    body: TabBarView(
                      children: [
                        LabworkDetailTab(r: r),
                        BidsTab(r: r, recipientId: r.recipientId),
                        ChatTab(r: r, recipientId: r.recipientId),
                        const FilesTab(),
                      ],
                    ),
                  ),
                );
              },
              error: (error, _) =>
                  Scaffold(body: Center(child: Text('common.error'.tr()))),
              loading: () => const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              ),
            );
          case RequestKind.materials:
            final materialsReqAsync = ref.watch(
              materialsRequestByIdProvider(requestId),
            );

            return materialsReqAsync.when(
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

                return DefaultTabController(
                  length: 4,
                  initialIndex: initalIndex,
                  child: Scaffold(
                    appBar: MaterialsRequestAppBar(
                      r: r,
                      userRole: u.role,
                      backTo: backTo,
                    ),
                    bottomNavigationBar: MaterialsRequestBottomActions(r: r),
                    body: TabBarView(
                      children: [
                        MaterialsDetailTab(r: r),
                        BidsTab(r: r, recipientId: r.recipientId),
                        ChatTab(r: r, recipientId: r.recipientId),
                        const FilesTab(),
                      ],
                    ),
                  ),
                );
              },
              error: (error, _) =>
                  Scaffold(body: Center(child: Text('common.error'.tr()))),
              loading: () => const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              ),
            );
        }
      },
      onUnAuthenticated: () => SignInPrompt(title: 'detail.tabs.title'.tr()),
    );
  }
}
