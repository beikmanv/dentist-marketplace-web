import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../data/models.dart';

class ChatDialog extends ConsumerStatefulWidget {
  final String requestId;
  const ChatDialog({super.key, required this.requestId});

  @override
  ConsumerState<ChatDialog> createState() => _ChatDialogState();
}

class _ChatDialogState extends ConsumerState<ChatDialog> {
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(chatForProvider(widget.requestId));
    final me = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Chat')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final ChatMessage m = messages[i];
                final mine = m.userId == me?.id;
                return Align(
                  alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: mine ? Colors.teal.shade100 : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(m.text),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Row(
            children: [
              Expanded(child: TextField(controller: _ctrl, decoration: const InputDecoration(contentPadding: EdgeInsets.all(12), hintText: 'Message...'))),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  final text = _ctrl.text.trim();
                  if (text.isEmpty || me == null) return;
                  ref.read(repoProvider).addMessage(
                    requestId: widget.requestId, userId: me.id, text: text,
                  );
                  _ctrl.clear();
                  setState(() {});
                },
              )
            ],
          ),
        ],
      ),
    );
  }
}
