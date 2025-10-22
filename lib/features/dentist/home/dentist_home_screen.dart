// lib/features/dentist/dentist_home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../core/providers.dart';
import '../../../data/models.dart';
import '../../auth/role_gate.dart' show showRoleSelectorSheet;

class DentistHomeScreen extends ConsumerWidget {
  const DentistHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.of(context).size.width >= 1000;

    return Scaffold(
      appBar: AppBar(
        title: Text('home.title'.tr()),
        actions: [
          // language switch (kept as-is)
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language),
            onSelected: (loc) => context.setLocale(loc),
            itemBuilder: (_) => const [
              PopupMenuItem(value: Locale('tr'), child: Text('Türkçe')),
              PopupMenuItem(value: Locale('en'), child: Text('English')),
            ],
          ),
          IconButton(
            tooltip: 'Switch role',
            icon: const Icon(Icons.switch_account_outlined),
            onPressed: () => showRoleSelectorSheet(context, ref),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // HERO / intro card
          _HeroCard(isWide: isWide),

          const SizedBox(height: 24),

          // 3 feature cards row (wraps on small screens)
          LayoutBuilder(
            builder: (c, cons) {
              final cardWidth = cons.maxWidth;
              final itemWidth = cardWidth >= 1200
                  ? (cardWidth - 32) / 3
                  : cardWidth >= 800
                  ? (cardWidth - 16) / 2
                  : cardWidth;

              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _FeatureCard(
                    width: itemWidth,
                    icon: Icons.shopping_bag_outlined,
                    title: 'home.card.material.title'.tr(),
                    subtitle: 'home.card.material.subtitle'.tr(),
                    onTap: () => context.push('/material/new'),
                  ),
                  _FeatureCard(
                    width: itemWidth,
                    icon: Icons.biotech_outlined,
                    title: 'home.card.laboratory.title'.tr(),
                    subtitle: 'home.card.laboratory.subtitle'.tr(),
                    onTap: () => context.push('/labs'),
                  ),
                  _FeatureCard(
                    width: itemWidth,
                    icon: Icons.inbox_outlined,
                    title: 'home.card.requests.title'.tr(),
                    subtitle: 'home.card.requests.subtitle'.tr(),
                    onTap: () => context.push('/requests?mine=1'),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.isWide});
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: kElevationToShadow[2],
      ),
      padding: const EdgeInsets.all(24),
      child: Flex(
        direction: isWide ? Axis.horizontal : Axis.vertical,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // left: text + buttons
          Flexible(
            flex: 3,
            child: Padding(
              padding: EdgeInsets.only(right: isWide ? 24 : 0, bottom: isWide ? 0 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'home.hero.title'.tr(),
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'home.hero.subtitle'.tr(),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      FilledButton.icon(
                        onPressed: () => context.push('/material/new'),
                        icon: const Icon(Icons.flash_on),
                        label: Text('home.cta.getStarted'.tr()),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => context.push('/requests'),
                        icon: const Icon(Icons.visibility_outlined),
                        label: Text('home.cta.viewRequests'.tr()),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // right: simple hero panel
          Flexible(
            flex: 3,
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).colorScheme.primary.withOpacity(.75),
                      Theme.of(context).colorScheme.secondary.withOpacity(.75),
                    ],
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.local_shipping_rounded, size: 96, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.width,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final double width;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: width,
      child: Card(
        elevation: 1.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(icon, color: theme.colorScheme.onPrimaryContainer),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}