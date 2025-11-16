import 'package:dental_marketplace_mvp/core/providers.dart' hide firebaseUserProvider;
import 'package:dental_marketplace_mvp/data/models/chat_message.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/chat_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class ChatTab extends ConsumerStatefulWidget {
  const ChatTab({super.key, required this.r});

  final RequestItem r;

  @override
  ConsumerState<ChatTab> createState() => _ChatTabState();
}

class _ChatTabState extends ConsumerState<ChatTab> {
  final _textCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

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
    // Use the raw Firebase auth user for "isMe" comparison
    final authUserAsync = ref.watch(firebaseUserProvider);

    return authUserAsync.when(
      data: (firebaseUser) {
        if (firebaseUser == null) {
          return const Center(child: Text('Sign in to chat'));
        }

        final messagesAsync =
        ref.watch(chatMessagesProvider(widget.r.id));
        final repo = ref.watch(repoProvider);

        return Column(
          children: [
            // ---------- MESSAGES LIST ----------
            Expanded(
              child: messagesAsync.when(
                data: (messages) {
                  if (messages.isEmpty) {
                    return const Center(
                      child: Text('No messages yet. Start the conversation!'),
                    );
                  }

                  // Auto-scroll when new messages arrive
                  WidgetsBinding.instance
                      .addPostFrameCallback((_) => _scrollToBottom());

                  return ListView.builder(
                    controller: _scrollCtrl,
                    padding: const EdgeInsets.all(12),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final m = messages[index];

                      debugPrint(
                        '[CHAT] msg=${m.text} userId=${m.userId} firebaseUid=${firebaseUser.uid}',
                      );

                      // Compare message userId with Firebase auth uid
                      final isMe = m.userId == firebaseUser.uid;
                      final senderName =
                          repo.getUserNameById(m.userId) ?? '—';

                      return _MessageBubble(
                        message: m,
                        isMe: isMe,
                        senderName: senderName,
                      );
                    },
                  );
                },
                loading: () =>
                const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e')),
              ),
            ),

            const Divider(height: 1),

            // ---------- INPUT ----------
            SafeArea(
              top: false,
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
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

                        await ref
                            .read(chatControllerProvider.notifier)
                            .send(
                          requestId: widget.r.id,
                          text: text,
                        );

                        _textCtrl.clear();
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
      loading: () =>
      const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.isMe,
    required this.senderName,
  });

  final ChatMessage message;
  final bool isMe;
  final String senderName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = isMe
        ? theme.colorScheme.primary
        : theme.colorScheme.surfaceContainerHighest;
    final fg = isMe
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSurfaceVariant;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: Card(
          color: bg,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isMe)
                  Text(
                    senderName,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: fg.withOpacity(0.8),
                    ),
                  ),
                Text(
                  message.text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: fg,
                  ),
                ),
                const SizedBox(height: 2),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    DateFormat.Hm().format(message.sentAt.toLocal()),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: fg.withOpacity(0.7),
                    ),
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