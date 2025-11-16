import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/bids_tab.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/details_tab.dart';
import 'package:dental_marketplace_mvp/features/requests/tabs/files_tab.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_app_bar.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_bottom_actions.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RequestDetailScreen extends ConsumerWidget {
  final String requestId;
  const RequestDetailScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        final labworkRequest = ref.watch(labworkRequestByIdProvider(requestId));
        final materialsRequest = ref.watch(
          materialsRequestByIdProvider(requestId),
        );

        final BaseRequest? r = labworkRequest.value ?? materialsRequest.value;

        final loading = labworkRequest.isLoading || materialsRequest.isLoading;
        final error = labworkRequest.hasError
            ? labworkRequest.error
            : materialsRequest.error;

        if (loading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (error != null) {
          return Scaffold(body: Center(child: Text('Error: $error')));
        }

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

        if (r.kind == RequestKind.materials) {
          return DefaultTabController(
            length: 3,
            child: Scaffold(
              appBar: MaterialsRequestAppBar(r: r as MaterialsRequest, backTo: backTo),
              bottomNavigationBar: MaterialsRequestBottomActions(r: r),
              body: TabBarView(
                children: [
                  MaterialsDetailTab(r: r),
                  BidsTab(r: r),
                  const FilesTab(),
                ],
              ),
            ),
          );
        }

        return DefaultTabController(
          length: 3,
          child: Scaffold(
            appBar: LabworkRequestAppBar(r: r as LabworkRequest, backTo: backTo),
            bottomNavigationBar: LabworkRequestBottomActions(r: r),
            body: TabBarView(
              children: [
                LabworkDetailTab(r: r),
                const FilesTab(),
              ],
            ),
          ),
        );
      },
      onUnAuthenticated: () => SignInPrompt(title: 'detail.tabs.title'.tr()),
    );
  }
}
