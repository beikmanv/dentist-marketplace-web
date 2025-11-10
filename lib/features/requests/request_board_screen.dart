import 'dart:math';

import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/request_item_providers.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/request_board_column.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class RequestsBoardScreen extends ConsumerWidget {
  const RequestsBoardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authUserAsync = ref.watch(authControllerProvider);

    return authUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return Scaffold(
            appBar: AppBar(title: Text('requestsBoard.title'.tr())),
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, size: 48),
                  const SizedBox(height: 12),
                  Text('auth.required'.tr()),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => context.go('/auth'),
                    child: Text('auth.signIn'.tr()),
                  ),
                ],
              ),
            ),
          );
        }

        // Watch grouped requests for the current user
        final groupedAsync = ref.watch(groupedRequestsProvider(currentUser));

        return groupedAsync.when(
          data: (groupedRequests) {
            List<MapEntry<RequestStatus, List<RequestItem>>> columns =
                groupedRequests.entries.toList();

            if (columns.isEmpty) {
              return Scaffold(
                appBar: AppBar(title: Text('requestsBoard.title'.tr())),
                body: Center(child: Text('requestsBoard.noRequestsYet'.tr())),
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
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemCount: columns.length,
                          itemBuilder: (context, index) {
                            final MapEntry(key: status, value: items) =
                                columns[index];
                            return RequestBoardColumn(
                              status: status,
                              items: items,
                              currentUser: currentUser,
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
