import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_inbox_item.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestsInboxScreen extends ConsumerWidget {
  const RequestsInboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        if (u.role == UserRole.dentist) {
          final labworkRequests = ref.watch(sentLabworkRequestsProvider);
          final materialsRequests = ref.watch(sentMaterialsRequestsProvider);

          final labworkRequestsList = labworkRequests.value ?? [];
          final materialsRequestsList = materialsRequests.value ?? [];

          final List<BaseRequest> requests = [...labworkRequestsList, ...materialsRequestsList];

          final loading =
              labworkRequests.isLoading || materialsRequests.isLoading;
          final error = labworkRequests.hasError
              ? labworkRequests.error
              : materialsRequests.error;

          if (loading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (error != null) {
            return Scaffold(body: Center(child: Text('common.error'.tr())));
          }

          return Scaffold(
            appBar: AppBar(
              title: Text('requestsInbox.title'.tr()),
              actions: appActions(context, ref),
            ),
            body: requests.isEmpty
                ? Center(child: Text('requestsInbox.noRequestsYet'.tr()))
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: requests.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) => requests[i].kind == RequestKind.materials ?  MaterialsRequestInboxItem(r: requests[i] as MaterialsRequest, user: u) : LabworkRequestInboxItem(r: requests[i] as LabworkRequest, user: u),
                  ),
          );
        }

        if (u.role == UserRole.lab) {
          final labworkRequestsAsync = ref.watch(
            receivedLabworkRequestsProvider,
          );

          return labworkRequestsAsync.when(
            data: (requests) {
              return Scaffold(
                appBar: AppBar(
                  title: Text('requestsInbox.title'.tr()),
                  actions: appActions(context, ref),
                ),
                body: requests == null || requests.isEmpty
                    ? Center(child: Text('requestsInbox.noRequestsYet'.tr()))
                    : ListView.separated(
                        padding: const EdgeInsets.all(12),
                        itemCount: requests.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, i) => LabworkRequestInboxItem(r: requests[i], user: u),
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

        final materialsRequestsAsync = ref.watch(receivedMaterialsRequestsProvider);

        return materialsRequestsAsync.when(
          data: (requests) {
            return Scaffold(
              appBar: AppBar(
                title: Text('requestsInbox.title'.tr()),
                actions: appActions(context, ref),
              ),
              body: requests == null || requests.isEmpty
                  ? Center(child: Text('requestsInbox.noRequestsYet'.tr()))
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: requests.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, i) =>
                          MaterialsRequestInboxItem(r: requests[i], user: u),
                    ),
            );
          },
          error: (error, _) =>
              Scaffold(body: Center(child: Text('common.error'.tr()))),
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
        );
      },
      onUnAuthenticated: () => SignInPrompt(title: 'requestsInbox.title'.tr()),
    );
  }
}
