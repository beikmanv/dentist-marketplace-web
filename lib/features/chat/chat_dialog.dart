import 'package:dental_marketplace_models/firestore_models.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/providers/chat_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatDialog extends ConsumerStatefulWidget {
  final String requestId;
  final String recipientId;
  final String requestKind;
  const ChatDialog({
    super.key,
    required this.requestId,
    required this.recipientId,
    required this.requestKind,
  });

  @override
  ConsumerState<ChatDialog> createState() => _ChatDialogState();
}

class _ChatDialogState extends ConsumerState<ChatDialog> {
  final _ctrl = TextEditingController();
  final _scrollCtrl = ScrollController(); // optional: auto-scroll

  void _send(User user, RequestKind requestKind) {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;

    final controller = ref.read(messageControllerProvider.notifier);

    controller.sendMessage(
      senderId: user.id,
      requestId: widget.requestId,
      text: text,
      recipientId: widget.recipientId,
      requestKind: requestKind,
    );

    _ctrl.clear();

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
    final requestKind =
        RequestKind.values
            .where((r) => r.name == widget.requestKind)
            .firstOrNull ??
        RequestKind.labwork;

    final messagesAsync = ref.watch(
      messagesForRequestProvider(widget.requestId, requestKind),
    );

    return messagesAsync.when(
      data: (messages) => AuthDependentBuilder(
        onAuthenticated: (u) => Scaffold(
          appBar: AppBar(title: const Text('Chat')),
          body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scrollCtrl, // <-- add controller
                  padding: const EdgeInsets.all(12),
                  itemCount: messages?.length ?? 0,
                  itemBuilder: (_, i) {
                    final m = messages?[i];
                    final mine = m?.senderId == u.id;
                    return Align(
                      alignment: mine
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: mine
                              ? Colors.teal.shade100
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(m?.text ?? ""),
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
                      textInputAction:
                          TextInputAction.send, // shows “Send” on mobile
                      onSubmitted: (_) =>
                          _send(u, requestKind), // Enter triggers send
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () =>
                        _send(u, requestKind), // Click triggers send
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      error: (_, _) => const SizedBox.shrink(),
      loading: () => const SizedBox.shrink(),
    );
  }
}
