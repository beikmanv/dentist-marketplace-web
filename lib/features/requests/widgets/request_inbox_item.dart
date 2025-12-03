import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_models/models/user.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/user_dependent_builder.dart';
import 'package:dental_marketplace_mvp/providers/request_providers.dart';
import 'package:dental_marketplace_mvp/utils/date_time_apis.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LabworkRequestInboxItem extends ConsumerWidget {
  final LabworkRequest r;
  final User user;

  const LabworkRequestInboxItem({
    super.key,
    required this.r,
    required this.user,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return UserDependentBuilder(
      userId: r.senderId,
      onUserFound: (sender) {
        final canDismiss =
            user.role == UserRole.dentist && r.senderId == user.id;
        final title = r.kind == RequestKind.labwork
            ? 'requestsInbox.lab'.tr()
            : 'requestsInbox.materials'.tr();

        if (canDismiss) {
          return Dismissible(
            key: ValueKey(r.id),
            direction: DismissDirection.horizontal,
            background: Container(
              color: Colors.red.withAlpha(27),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Icon(Icons.delete, color: Colors.red),
            ),
            secondaryBackground: Container(
              color: Colors.red.withAlpha(27),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Icon(Icons.delete, color: Colors.red),
            ),
            confirmDismiss: (_) async {
              return await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text('requestsInbox.deleteRequestTitle'.tr()),
                  content: Text('requestsInbox.deleteRequestContent'.tr()),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text('common.cancel'.tr()),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text('common.delete'.tr()),
                    ),
                  ],
                ),
              );
            },
            onDismissed: (_) async {
              await _handleItemDeletion(ref, context, r);
            },
            child: Card(
              child: ListTile(
                key: ValueKey(r.id),
                leading: const Icon(Icons.inventory_2_outlined),
                title: Text(title),
                subtitle: Text(
                  '${r.id} ${'requestsInbox.by'.tr()} ${sender.profile.name} • ${r.status.name.toUpperCase()} • ${r.requestedAt.toLocalFull(context)}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'common.delete'.tr(),
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text(
                              'requestsInbox.deleteRequestTitle'.tr(),
                            ),
                            content: Text(
                              'requestsInbox.deleteRequestContent'.tr(),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: Text('common.cancel'.tr()),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: Text('common.delete'.tr()),
                              ),
                            ],
                          ),
                        );

                        if (ok == true && context.mounted) {
                          await _handleItemDeletion(ref, context, r);
                        }
                      },
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
                onTap: () {
                  final backTo = GoRouterState.of(context).uri.toString();
                  context.pushNamed(
                    'request::Detail',
                    pathParameters: {'id': r.id, 'requestKind': r.kind.name},
                    extra: {'backTo': backTo},
                  );
                },
              ),
            ),
          );
        }

        return Dismissible(
          key: ValueKey(r.id),
          direction: DismissDirection.none,
          background: Container(
            color: Colors.red.withAlpha(27),
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Icon(Icons.delete, color: Colors.red),
          ),
          secondaryBackground: Container(
            color: Colors.red.withAlpha(27),
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Icon(Icons.delete, color: Colors.red),
          ),
          child: Card(
            child: ListTile(
              key: ValueKey(r.id),
              leading: const Icon(Icons.inventory_2_outlined),
              title: Text(title),
              subtitle: Text(
                '${r.id} ${'requestsInbox.by'.tr()} ${sender.profile.name} • ${r.status.name.toUpperCase()} • ${r.requestedAt.toLocalFull(context)}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [const Icon(Icons.chevron_right)],
              ),
              onTap: () {
                final backTo = GoRouterState.of(context).uri.toString();
                context.pushNamed(
                  'request::Detail',
                  pathParameters: {'id': r.id, 'requestKind': r.kind.name},
                  extra: {'backTo': backTo},
                );
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleItemDeletion(
    WidgetRef ref,
    BuildContext context,
    LabworkRequest r,
  ) async {
    final controller = ref.read(labworkRequestControllerProvider.notifier);

    try {
      await controller.deleteLabworkRequest(r.id);

      if (context.mounted) {
        showSnackBar(context, 'requestsInbox.requestDeleted'.tr());
      }
    } catch (e, st) {
      debugPrint('❌ Deletion failed: $e\n$st');
      if (context.mounted) {
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }
}

class MaterialsRequestInboxItem extends ConsumerWidget {
  final MaterialsRequest r;
  final User user;

  const MaterialsRequestInboxItem({
    super.key,
    required this.r,
    required this.user,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return UserDependentBuilder(
      userId: r.senderId,
      onUserFound: (sender) {
        final canDismiss =
            user.role == UserRole.dentist && r.senderId == user.id;
        final title = 'requestsInbox.materials'.tr();

        if (canDismiss) {
          return Dismissible(
            key: ValueKey(r.id),
            direction: DismissDirection.horizontal,
            background: Container(
              color: Colors.red.withAlpha(27),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Icon(Icons.delete, color: Colors.red),
            ),
            secondaryBackground: Container(
              color: Colors.red.withAlpha(27),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Icon(Icons.delete, color: Colors.red),
            ),
            confirmDismiss: (_) async {
              return await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text('requestsInbox.deleteRequestTitle'.tr()),
                  content: Text('requestsInbox.deleteRequestContent'.tr()),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text('common.cancel'.tr()),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text('common.delete'.tr()),
                    ),
                  ],
                ),
              );
            },
            onDismissed: (_) async {
              await _handleItemDeletion(ref, context, r);
            },
            child: Card(
              child: ListTile(
                key: ValueKey(r.id),
                leading: const Icon(Icons.inventory_2_outlined),
                title: Text(title),
                subtitle: Text(
                  '${r.id} ${'requestsInbox.by'.tr()} ${sender.profile.name} • ${r.status.name.toUpperCase()} • ${r.requestedAt.toLocalFull(context)}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'common.delete'.tr(),
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text(
                              'requestsInbox.deleteRequestTitle'.tr(),
                            ),
                            content: Text(
                              'requestsInbox.deleteRequestContent'.tr(),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: Text('common.cancel'.tr()),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: Text('common.delete'.tr()),
                              ),
                            ],
                          ),
                        );

                        if (ok == true && context.mounted) {
                          await _handleItemDeletion(ref, context, r);
                        }
                      },
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
                onTap: () {
                  final backTo = GoRouterState.of(context).uri.toString();
                  context.pushNamed(
                    'request::Detail',
                    pathParameters: {'id': r.id, 'requestKind': r.kind.name},
                    extra: {'backTo': backTo},
                  );
                },
              ),
            ),
          );
        }

        return Dismissible(
          key: ValueKey(r.id),
          direction: DismissDirection.none,
          background: Container(
            color: Colors.red.withAlpha(27),
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Icon(Icons.delete, color: Colors.red),
          ),
          secondaryBackground: Container(
            color: Colors.red.withAlpha(27),
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Icon(Icons.delete, color: Colors.red),
          ),
          child: Card(
            child: ListTile(
              key: ValueKey(r.id),
              leading: const Icon(Icons.inventory_2_outlined),
              title: Text(title),
              subtitle: Text(
                '${r.id} ${'requestsInbox.by'.tr()} ${sender.profile.name} • ${r.status.name.toUpperCase()} • ${r.requestedAt.toLocalFull(context)}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [const Icon(Icons.chevron_right)],
              ),
              onTap: () {
                final backTo = GoRouterState.of(context).uri.toString();
                context.pushNamed(
                  'request::Detail',
                  pathParameters: {'id': r.id, 'requestKind': r.kind.name},
                  extra: {'backTo': backTo},
                );
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleItemDeletion(
    WidgetRef ref,
    BuildContext context,
    MaterialsRequest r,
  ) async {
    final controller = ref.read(materialsRequestControllerProvider.notifier);

    try {
      await controller.deleteMaterialsRequest(r.id);

      if (context.mounted) {
        showSnackBar(context, 'requestsInbox.requestDeleted'.tr());
      }
    } catch (e, st) {
      debugPrint('❌ Deletion failed: $e\n$st');
      if (context.mounted) {
        showSnackBar(context, 'common.error'.tr());
      }
    }
  }
}
