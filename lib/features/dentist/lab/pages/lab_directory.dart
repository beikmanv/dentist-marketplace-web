import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/providers.dart';
import '../../../../data/models.dart';
import '../../../../core/app_actions.dart';

class LabDirectoryPage extends ConsumerWidget {
  const LabDirectoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    // Adjust role check if your model differs
    final labs = repo.users.where((u) => u.role == Role.lab).toList();
    labs.sort((a, b) {
      final ar = a.rating ?? 0;
      final br = b.rating ?? 0;
      final byRating = br.compareTo(ar);
      if (byRating != 0) return byRating;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return Scaffold(
      appBar: AppBar(
        title: Text('labs.title'.tr()), // i18n
        actions: appActions(
          context,
          ref,
          includeInbox: true,
          includeMap: true,
          includeChat: true,
        ),
      ),
      body: labs.isEmpty
          ? Center(child: Text('labs.empty'.tr()))
          : ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: labs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) {
          final lab = labs[i];
          final subtitle = '★ ${lab.rating != null ? lab.rating!.toStringAsFixed(1) : '—'}';
          return Card(
            child: ListTile(
              leading: const Icon(Icons.science_outlined),
              title: Text(lab.name),
              subtitle: Text(subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                debugPrint('🟦 [LabDirectory] tap → labId=${lab.id} name=${lab.name}');
                context.push('/labs/${lab.id}/confirm');
              },            ),
          );
        },
      ),
    );
  }
}