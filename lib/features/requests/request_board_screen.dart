import 'dart:math';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_board_column.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';

class RequestsBoardScreen extends ConsumerWidget {
  const RequestsBoardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        final labworkRequests = ref.watch(groupedLabworkRequestsProvider);
        final materialsRequests = ref.watch(groupedMaterialsRequestsProvider);

        final r = labworkRequests.value ?? materialsRequests.value;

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

        final columns = r?.entries.toList();

        if (columns == null || columns.isEmpty) {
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

        double width = min(MediaQuery.sizeOf(context).width, 2140);
        double height = min(MediaQuery.sizeOf(context).height, 1080);

        return Scaffold(
          appBar: AppBar(title: Text('requestsBoard.title'.tr())),
          body: SizedBox(
            width: width,
            height: height,
            child: Padding(
              padding: EdgeInsetsGeometry.directional(start: 64, end: 64),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemCount: columns.length,
                      itemBuilder: (context, index) {
                        final MapEntry(key: status, value: items) =
                            columns[index];
                        return RequestBoardColumn(
                          status: status,
                          items: items,
                          currentUser: u,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      onUnAuthenticated: () => SignInPrompt(title: 'requestsBoard.title'.tr()),
    );
  }
}
