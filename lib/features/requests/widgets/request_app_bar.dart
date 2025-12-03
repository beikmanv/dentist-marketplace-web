import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/core/i18n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LabworkRequestAppBar extends ConsumerWidget
    implements PreferredSizeWidget {
  const LabworkRequestAppBar({
    super.key,
    required this.r,
    required this.userRole,
    required this.backTo,
  });
  final LabworkRequest r;
  final UserRole userRole;
  final String? backTo;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 48);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: 'Back',
        onPressed: () {
          final router = GoRouter.of(context);
          if (router.canPop()) {
            router.pop();
          } else if (backTo != null && backTo!.isNotEmpty) {
            router.go(backTo!);
          } else {
            router.go('/${userRole.name}/home');
          }
        },
      ),
      title: Text('${t('detail.title.prefix')}${r.id.substring(0, 6)}'),
      actions: appActions(
        context,
        ref,
        includeInbox: true,
        includeMap: false,
        includeChat: true,
      ),
      bottom: TabBar(
        tabs: [
          Tab(text: t('detail.tabs.details')),
          Tab(text: t('detail.tabs.chat')),
          Tab(text: t('detail.tabs.files')),
        ],
      ),
    );
  }
}

class MaterialsRequestAppBar extends ConsumerWidget
    implements PreferredSizeWidget {
  const MaterialsRequestAppBar({
    super.key,
    required this.r,
    required this.userRole,
    required this.backTo,
  });
  final MaterialsRequest r;
  final UserRole userRole;
  final String? backTo;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 48);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: 'Back',
        onPressed: () {
          final router = GoRouter.of(context);
          if (router.canPop()) {
            router.pop();
          } else if (backTo != null && backTo!.isNotEmpty) {
            router.go(backTo!);
          } else {
            router.go('/${userRole.name}/home');
          }
        },
      ),
      title: Text('${t('detail.title.prefix')}${r.id.substring(0, 6)}'),
      actions: appActions(
        context,
        ref,
        includeInbox: true,
        includeMap: false,
        includeChat: true,
      ),
      bottom: TabBar(
        tabs: [
          Tab(text: t('detail.tabs.details')),
          Tab(text: t('detail.tabs.bids')),
          Tab(text: t('detail.tabs.chat')),
          Tab(text: t('detail.tabs.files')),
        ],
      ),
    );
  }
}
