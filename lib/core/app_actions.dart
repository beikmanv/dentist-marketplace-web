import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_mvp/features/auth/role_gate.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// One place for our standard top-right action buttons.
/// Includes: language, role switch, map, inbox (role-aware), chat (global hint).
List<Widget> appActions(
    BuildContext context,
    WidgetRef ref, {
      bool includeMap = true,
      bool includeInbox = true,
      bool includeChat = true,
    }) {

  void openInbox() {
    final controller = ref.watch(userControllerProvider);
    // Lab sees lab inbox, others see their own requests
    final path = controller.value?.role == UserRole.lab ? '/lab/requests' : '/requests';
    context.push(path);
  }

  void chatHint() {
    // Chat is per-request; show a small tip if pressed globally
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Open a request to chat.')),
    );
  }

  return [
    // Language
    PopupMenuButton<Locale>(
      icon: const Icon(Icons.language),
      onSelected: (loc) => context.setLocale(loc),
      itemBuilder: (_) => const [
        PopupMenuItem(value: Locale('tr'), child: Text('Türkçe')),
        PopupMenuItem(value: Locale('en'), child: Text('English')),
      ],
    ),

    // Switch role
    IconButton(
      tooltip: 'Switch role',
      icon: const Icon(Icons.switch_account_outlined),
      onPressed: () => showRoleSelectorSheet(context, ref),
    ),

    // Map
    if (includeMap)
      IconButton(
        tooltip: 'Map',
        icon: const Icon(Icons.map_outlined),
        onPressed: () => context.push('/map'),
      ),

    // Inbox (role-aware)
    if (includeInbox)
      IconButton(
        tooltip: 'Inbox',
        icon: const Icon(Icons.inbox_outlined),
        onPressed: openInbox,
      ),

    // Chat (global)
    if (includeChat)
      IconButton(
        tooltip: 'Chat',
        icon: const Icon(Icons.chat_bubble_outline),
        onPressed: chatHint,
      ),

    // Sign out
    IconButton(
    tooltip: 'Sign out',
    icon: const Icon(Icons.logout),
      onPressed: () async {
        try {
          await FirebaseAuth.instance.signOut();
        } finally {
          if (context.mounted) {
            // Replace is better for web: updates URL and clears history entry
            context.replace('/auth');

            // Extra nudge for web/hot-reload edge cases
            try { GoRouter.of(context).refresh(); } catch (_) {}

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Signed out')),
            );
          }
        }
      },
    ),
  ];
}