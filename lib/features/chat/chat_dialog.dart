import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/providers.dart';       // for repoProvider, currentUserProvider


class ChatDialog extends ConsumerStatefulWidget {
  final String requestId;
  const ChatDialog({super.key, required this.requestId});

  @override
  ConsumerState<ChatDialog> createState() => _ChatDialogState();
}

class _ChatDialogState extends ConsumerState<ChatDialog> {
  final ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final msgs = ref.watch(repoProvider).chatFor(widget.requestId);
    final me = ref.watch(currentUserProvider)!;
    return AlertDialog(
      title: const Text('Request Chat'),
      content: SizedBox(
        width: 600,
        height: 400,
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: msgs.length,
                itemBuilder: (_, i) {
                  final m = msgs[i];
                  final isMe = m.userId == me.id;
                  final who = ref.read(repoProvider).users.firstWhere((u) => u.id == m.userId).name;
                  return Align(
                    alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isMe ? Colors.blue.shade50 : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(who, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                        Text(m.text),
                        Text(DateFormat('HH:mm').format(m.sentAt), style: const TextStyle(fontSize: 11, color: Colors.black45)),
                      ]),
                    ),
                  );
                },
              ),
            ),
            Row(children: [
              Expanded(
                child: TextField(
                  controller: ctrl,
                  decoration: const InputDecoration(hintText: 'Message...'),
                  onSubmitted: (_) => _send(),
                ),
              ),
              IconButton(onPressed: _send, icon: const Icon(Icons.send))
            ])
          ],
        ),
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
    );
  }

  void _send() {
    final text = ctrl.text.trim();
    if (text.isEmpty) return;
    ref.read(repoProvider).addMessage(requestId: widget.requestId, userId: ref.read(currentUserProvider)!.id, text: text);
    ctrl.clear();
    setState(() {});
  }
}