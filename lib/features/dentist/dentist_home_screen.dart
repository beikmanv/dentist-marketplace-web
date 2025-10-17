import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../data/models.dart';
import 'package:easy_localization/easy_localization.dart';
import '../auth/widgets/role_selector.dart';

class DentistHomeScreen extends ConsumerWidget {
  const DentistHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);
    final all = ref.watch(repoProvider).requests;
    final myRequests = me == null
        ? const <RequestItem>[]
        : all.where((r) => r.dentistId == me.id).toList()
      ..sort((a,b)=>b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      appBar: AppBar(
        title: Text('home.dentistTitle'.tr()),
        actions: [
          // 🌐 Language switch
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language),
            onSelected: (loc) => context.setLocale(loc),
            itemBuilder: (_) => const [
              PopupMenuItem(value: Locale('tr'), child: Text('Türkçe')),
              PopupMenuItem(value: Locale('en'), child: Text('English')),
            ],
          ),

          // 🔄 Role switch
          IconButton(
            tooltip: 'Switch role',
            icon: const Icon(Icons.swap_horiz),
            onPressed: () => RoleSelector.show(context, ref),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Main CTAs
            _Card('Material Order', Icons.shopping_cart, () => context.push('/material/new')),
            const SizedBox(height: 12),
            _Card('Request Laboratory', Icons.biotech, () => context.push('/lab/list')),
            const SizedBox(height: 12),
            _Card('Map', Icons.map, () => context.push('/map')),

            const SizedBox(height: 16),

            // Active requests
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Active Requests', style: Theme.of(context).textTheme.titleMedium),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: myRequests.isEmpty
                  ? const Center(child: Text('No active requests yet.'))
                  : ListView.separated(
                itemCount: myRequests.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final r = myRequests[i];
                  final status = switch (r.status) {
                    RequestStatus.requested => 'Requested',
                    RequestStatus.accepted  => 'Accepted',
                    RequestStatus.completed => 'Completed',
                  };
                  final title = r.type == RequestType.materials
                      ? 'Materials: ${r.items.map((e)=>e.name).join(', ')}'
                      : 'Lab case → ${r.targetId ?? 'Lab'}';

                  return ListTile(
                    leading: Icon(r.type == RequestType.materials ? Icons.inventory : Icons.biotech),
                    title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text(status),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // Go to detail (then use Chat / Map from AppBar)
                      context.push('/request/${r.id}');
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }



  void _applyRole(WidgetRef ref, Role role) {
    final u = ref.read(currentUserProvider);
    if (u == null) return;
    ref.read(currentUserProvider.notifier).state = AppUser(
      id: u.id,
      name: u.name,
      role: role,
      location: u.location,
      rating: u.rating,
      about: u.about,
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  const _Card(this.title, this.icon, this.onTap, {super.key});

  @override
  Widget build(BuildContext c) => Card(
    child: ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    ),
  );

}
