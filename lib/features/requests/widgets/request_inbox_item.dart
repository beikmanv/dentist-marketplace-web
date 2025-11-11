import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/providers/app_user_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/request_item_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RequestInboxItem extends ConsumerWidget {
  final RequestItem r;
  final AppUser user;

  const RequestInboxItem({super.key, required this.r, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canDismiss = user.role == Role.dentist && r.dentistId == user.id;

    String title;
    if (r.type == RequestType.materials) {
      title =
          '${'requestsInbox.materials'.tr()}: ${r.items.isNotEmpty ? r.items.map((e) => e.name).join(', ') : '—'}';
    } else {
      // Treat any non-material request as a Lab request.
      // If your demo stores lab requests as a single item like
      // "Laboratory Case for <Lab>", show that label; otherwise fallback.
      final labLabel = r.items.isNotEmpty ? r.items.first.name : 'Case';
      title = '${'requestsInbox.lab'.tr()}: $labLabel';
    }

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
              '${r.id} ${'requestsInbox.by'.tr()} ${user.name} • ${r.status.name.toUpperCase()} • ${r.createdAt}',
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
                        title: Text('requestsInbox.deleteRequestTitle'.tr()),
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
              context.push('/request/${r.id}', extra: {'backTo': backTo});
            },
          ),
        ),
      );
    }

    final dentistAsync = ref.watch(appUserById(r.dentistId));
    return dentistAsync.when(
      data: (dentist) {
        if (dentist == null) return const SizedBox.shrink();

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
                '${r.id} ${'requestsInbox.by'.tr()} ${dentist.name} • ${r.status.name.toUpperCase()} • ${r.createdAt}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [const Icon(Icons.chevron_right)],
              ),
              onTap: () {
                final backTo = GoRouterState.of(context).uri.toString();
                context.push('/request/${r.id}', extra: {'backTo': backTo});
              },
            ),
          ),
        );
      },
      loading: () => Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: $e')),
    );
  }

  Future<void> _handleItemDeletion(
    WidgetRef ref,
    BuildContext context,
    RequestItem item,
  ) async {
    final controller = ref.read(requestItemControllerProvider.notifier);

    try {
      await controller.deleteRequest(item: item);

      if (context.mounted) {
        showSnackBar(context, 'requestsInbox.requestDeleted'.tr());
      }
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, '$e');
      }
    }
  }
}
