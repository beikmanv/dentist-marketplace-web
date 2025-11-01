import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

import '../core/providers.dart';
import '../features/auth/role_gate.dart' show showRoleSelectorSheet;
import '../data/models.dart';

/// One place for our standard top-right action buttons.
/// Includes: language, role switch, map, inbox (role-aware), chat (global hint).
List<Widget> appActions(
    BuildContext context,
    WidgetRef ref, {
      bool includeMap = true,
      bool includeInbox = true,
      bool includeChat = true,
    }) {
  final user = ref.read(currentUserProvider);
  final isLab = user?.role == Role.lab;

  void openInbox() {
    // Lab sees lab inbox, others see their own requests
    final path = isLab ? '/requests?lab=1' : '/requests?mine=1';
    context.push(path);
  }

  void chatHint() {
    // Chat is per-request; show a small tip if pressed globally
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('snack.openRequestToChat'.tr())),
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
      tooltip: 'action.switchRole'.tr(),
      icon: const Icon(Icons.switch_account_outlined),
      onPressed: () => showRoleSelectorSheet(context, ref),
    ),

    // Map
    if (includeMap)
      IconButton(
        tooltip: 'action.map'.tr(),
        icon: const Icon(Icons.map_outlined),
        onPressed: () => context.push('/map'),
      ),

    // Inbox (role-aware)
    if (includeInbox)
      IconButton(
        tooltip: 'action.inbox'.tr(),
        icon: const Icon(Icons.inbox_outlined),
        onPressed: openInbox,
      ),

    // Chat (global)
    if (includeChat)
      IconButton(
        tooltip: 'action.chat'.tr(),
        icon: const Icon(Icons.chat_bubble_outline),
        onPressed: chatHint,
      ),
  ];
}