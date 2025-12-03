import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/message.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/providers/chat_providers.dart';
import 'package:dental_marketplace_mvp/utils/date_time_apis.dart';
import 'package:dental_marketplace_mvp/utils/map_apis.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatTab extends ConsumerStatefulWidget {
  const ChatTab({super.key, required this.r, required this.recipientId});

  final BaseRequest r;
  final String? recipientId;

  @override
  ConsumerState<ChatTab> createState() => _ChatTabState();
}

class _ChatTabState extends ConsumerState<ChatTab> {
  final _textCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  bool submitting = false;
  Message? _optimisticMessage;

  @override
  void dispose() {
    _textCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (!_scrollCtrl.hasClients) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollCtrl.animateTo(
        _scrollCtrl.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        final messagesAsync = ref.watch(
          messagesForRequestProvider(widget.r.id, widget.r.kind),
        );

        return Column(
          children: [
            Expanded(
              child: messagesAsync.when(
                data: (messages) {
                  if (messages == null || messages.isEmpty) {
                    return Center(
                      child: Text(
                        widget.recipientId == null
                            ? u.id == widget.r.senderId
                                  ? "You'll be able to send messages once the request has been accepted"
                                  : "You'll be able to send messages once you've been assigned the order"
                            : 'No messages yet. Start the conversation!',
                      ),
                    );
                  }

                  // Auto-scroll when new messages arrive
                  WidgetsBinding.instance.addPostFrameCallback(
                    (_) => _scrollToBottom(),
                  );

                  return ListView.builder(
                    controller: _scrollCtrl,
                    padding: const EdgeInsets.all(12),
                    itemCount: messages.length,
                    itemBuilder: (_, i) => _MessageBubble(
                      r: widget.r.kind,
                      uid: u.id,
                      m: messages[i],
                    ),
                  );
                },
                error: (_, _) => const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
              ),
            ),
            // Container(
            //   padding: EdgeInsets.all(_optimisticMessage == null ? 0 : 12),
            //   child: _MessageBubble(
            //     r: widget.r.kind,
            //     uid: u.id,
            //     m: _optimisticMessage,
            //   ),
            // ),

            const Divider(height: 1),

            // ---------- INPUT ----------
            if (widget.recipientId != null)
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _textCtrl,
                          minLines: 1,
                          maxLines: 4,
                          decoration: const InputDecoration(
                            hintText: 'Type a message…',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        icon: const Icon(Icons.send),
                        onPressed: () async {
                          final text = _textCtrl.text.trim();
                          if (text.isEmpty) return;

                          final newM = ref
                              .read(messageControllerProvider.notifier)
                              .createMessage(
                                senderId: u.id,
                                senderName: u.name,
                                requestId: widget.r.id,
                                requestKind: widget.r.kind,
                                text: text,
                              );

                          setState(() {
                            submitting = true;
                            _optimisticMessage = newM;
                          });

                          await Future.delayed(Duration(seconds: 3));

                          await ref
                              .read(messageControllerProvider.notifier)
                              .sendMessage(m: newM, requestKind: widget.r.kind);

                          _textCtrl.clear();
                          setState(() {
                            submitting = false;
                            _optimisticMessage = null;
                          });
                          _scrollToBottom();
                        },
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
      onUnAuthenticated: () => const Center(child: Text('Sign in to chat')),
    );
  }
}

class _MessageBubble extends ConsumerWidget {
  const _MessageBubble({required this.r, required this.uid, required this.m});

  final RequestKind r;
  final String uid;
  final Message? m;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = this.m;

    if (m == null) {
      return SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final isSender = m.senderId == uid;
    final bg = isSender
        ? theme.colorScheme.primary
        : theme.colorScheme.surfaceContainerHighest;
    final fg = isSender
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSurfaceVariant;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!isSender && m.status != MessageStatus.read) {
        await ref
            .read(messageControllerProvider.notifier)
            .updateMessage(
              id: m.id,
              requestId: m.requestId,
              requestKind: r,
              status: MessageStatus.read,
            );
      }
    });

    debugPrint('[CHAT] ${m.toJson().prettify()}');

    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: Card(
          color: bg,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isSender)
                  Text(
                    m.senderName,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: fg.withAlpha(204),
                    ),
                  ),
                Text(
                  m.text,
                  style: theme.textTheme.bodyMedium?.copyWith(color: fg),
                ),
                const SizedBox(height: 2),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        m.createdAt!.toLocalTimeOnly(context),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: fg.withAlpha(178),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        m.status == MessageStatus.sent
                            ? Icons.check
                            : Icons.done_all,
                        color: m.status == MessageStatus.read
                            ? Colors.blueAccent
                            : Colors.black.withAlpha(54),
                        size: 14,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
