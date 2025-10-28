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
  final _scrollCtrl = ScrollController(); // optional: auto-scroll

  void _send() {
    final me = ref.read(currentUserProvider);
    final text = _ctrl.text.trim();
    if (text.isEmpty || me == null) return;

    ref.read(repoProvider).addMessage(
      requestId: widget.requestId,
      userId: me.id,
      text: text,
    );

    _ctrl.clear();

    // Force the provider to recompute since MockRepo isn't reactive
    ref.invalidate(chatForProvider(widget.requestId));

    // (nice) scroll to bottom after next frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });

    setState(() {}); // keep for now (mock repo)
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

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
              controller: _scrollCtrl,                // <-- add controller
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final m = messages[i];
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
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.all(12),
                    hintText: 'Message...',
                  ),
                  textInputAction: TextInputAction.send, // shows “Send” on mobile
                  onSubmitted: (_) => _send(),           // Enter triggers send
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: _send,                        // Click triggers send
              ),
            ],
          ),
        ],
      ),
    );
  }
}
