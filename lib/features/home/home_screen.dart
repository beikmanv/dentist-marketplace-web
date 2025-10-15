import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// GoRouter extensions -> context.push()/context.go()
import 'package:go_router/go_router.dart';

// Flutter Animate -> Animate, FadeEffect, SlideEffect, etc.
import 'package:flutter_animate/flutter_animate.dart';

// App modules
import '../../core/providers.dart';   // repoProvider, currentUserProvider
import '../../core/i18n.dart';        // t('...') translator
import '../../data/models.dart';      // Role, etc.

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final isDentist = user!.role == Role.dentist;

    final actions = <Widget>[
      // Dentist sees only two actions
      if (isDentist)
        _ActionCard(
          title: t('home.action.materialOrder.title'),
          icon: Icons.shopping_cart_checkout,
          onTap: () => context.push('/request/new'),
          subtitle: t('home.action.materialOrder.sub'),
        ),
      if (isDentist)
        _ActionCard(
          title: t('home.action.labRequest.title'),
          icon: Icons.biotech,
          onTap: () => context.push('/request/new'),
          subtitle: t('home.action.labRequest.sub'),
        ),

      // Non-dentist roles (supplier/lab) keep “Browse” + “My Requests”
      if (!isDentist)
        _ActionCard(
          title: t('home.action.browse.title'),
          icon: Icons.list_alt,
          onTap: () => context.push('/requests'),
          subtitle: t('home.action.browse.sub'),
        ),
      if (!isDentist)
        _ActionCard(
          title: t('home.action.myRequests.title'),
          icon: Icons.inbox,
          onTap: () => context.push('/requests'),
          subtitle: t('home.action.myRequests.sub'),
        ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.medical_services, size: 22),
            const SizedBox(width: 8),
            Text(
              t('app.title'),
              style: Theme.of(context)
                  .textTheme
                  .titleLarge!
                  .copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(currentUserProvider.notifier).state = null;
              context.go('/');
            },
            tooltip: t('action.logout'),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8FBFF), Color(0xFFEFF6FF)],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Hero
                    Animate(
                      effects: const [FadeEffect(duration: Duration(milliseconds: 300))],
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 24, offset: const Offset(0, 10))],
                        ),
                        child: LayoutBuilder(
                          builder: (context, c) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        t('home.headline'),
                                        style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w800),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        t('home.subhead'),
                                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.black54),
                                      ),
                                      const SizedBox(height: 16),
                                      Wrap(
                                        spacing: 10,
                                        runSpacing: 10,
                                        children: [
                                          FilledButton.icon(
                                            onPressed: () => context.push(isDentist ? '/request/new' : '/requests'),
                                            icon: const Icon(Icons.flash_on),
                                            label: Text(t('home.getStarted')),
                                          ),
                                          FilledButton.tonalIcon(
                                            onPressed: () => context.push('/requests'),
                                            icon: const Icon(Icons.visibility),
                                            label: Text(t('home.viewRequests')),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (c.maxWidth > 800)
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 24),
                                      child: Animate(
                                        effects: const [
                                          FadeEffect(duration: Duration(milliseconds: 400)),
                                          SlideEffect(begin: Offset(0, .1), end: Offset.zero, duration: Duration(milliseconds: 400)),
                                        ],
                                        child: const _HeroGraphic(),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Actions
                    LayoutBuilder(
                      builder: (context, c) {
                        final crossAxisCount = c.maxWidth > 1000 ? 3 : c.maxWidth > 700 ? 2 : 1;
                        return Animate(
                          effects: const [FadeEffect(duration: Duration(milliseconds: 350))],
                          child: GridView.count(
                            crossAxisCount: crossAxisCount,
                            childAspectRatio: 1.9,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            children: actions,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroGraphic extends StatelessWidget {
  const _HeroGraphic();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF60A5FA)]),
        ),
        child: const Stack(
          children: [
            Positioned.fill(child: Icon(Icons.map, size: 160, color: Colors.white24)),
            Align(alignment: Alignment.center, child: Icon(Icons.local_shipping, size: 80, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  const _ActionCard({required this.title, required this.subtitle, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.white, Color(0xFFF6FAFF)]),
          ),
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(subtitle, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black54)),
                ]),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
