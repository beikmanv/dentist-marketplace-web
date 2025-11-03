import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/i18n.dart';
import '../../../core/providers.dart';
import '../../../data/models.dart';
import '../../chat/chat_dialog.dart';

class RequestBottomActions extends ConsumerWidget {
  const RequestBottomActions({super.key, required this.r});
  final RequestItem r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider);
    if (user == null) return const SizedBox.shrink();
    final isDentist = user.role == Role.dentist;
    final isLab = user.role == Role.lab;

    final bool canMarkCompleted = isDentist &&
        r.dentistId == user.id &&
        r.status == RequestStatus.delivered;
    final bool canLabDecide = isLab &&
        r.type == RequestType.labwork &&
        r.status == RequestStatus.requested &&
        r.targetId == user.id;

    return BottomAppBar(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(children: [
          FilledButton.tonal(
            onPressed: () => showDialog(context: context, builder: (_) => ChatDialog(requestId: r.id)),
            child: Text(t('action.chat')),
          ),
          const Spacer(),
          if (canMarkCompleted)
            FilledButton(
              onPressed: () {
                repo.completeRequest(r.id);
                ref.invalidate(requestsProvider);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('action.completed'))));
              },
              child: Text(t('action.markCompleted')),
            ),
          if (canLabDecide)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FilledButton(
                  onPressed: () {
                    repo.acceptLabRequestBy(requestId: r.id, labId: user.id);
                    ref.invalidate(requestsProvider);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request accepted.')));
                  },
                  child: Text(t('action.accept')),
                ),
                const SizedBox(width: 8),
                FilledButton.tonal(
                  onPressed: () {
                    repo.declineLabRequest(r.id);
                    ref.invalidate(requestsProvider);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request declined.')));
                  },
                  child: Text(t('action.decline')),
                ),
              ],
            ),
        ]),
      ),
    );
  }
}