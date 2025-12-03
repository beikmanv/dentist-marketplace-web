import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/features/auth/widgets/auth_dependent_builder.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

// Expected i18n keys (en.json/tr.json):
// lab.profile.title, lab.profile.editTip, lab.profile.editSoon,
// lab.profile.about, lab.profile.noAbout,
// lab.profile.priceList, lab.profile.price.zirconia, lab.profile.price.emax, lab.profile.price.nightGuard,
// lab.profile.gallery, lab.profile.notFound, lab.profile.requestThisLab

class LabProfileScreen extends ConsumerWidget {
  const LabProfileScreen({super.key, this.labId});
  final String? labId; // if null → show current lab’s profile

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthDependentBuilder(
      onAuthenticated: (u) {
        if (labId == null) {
          final lab = u;

          return Scaffold(
            appBar: AppBar(
              title: Text('lab.profile.title'.tr()),
              actions: [
                ...appActions(
                  context,
                  ref,
                  includeInbox: true,
                  includeMap: true,
                  includeChat: true,
                ),
                IconButton(
                  tooltip: 'lab.profile.editTip'.tr(),
                  onPressed: () {
                    showSnackBar(context, 'lab.profile.editSoon'.tr());
                  },
                  icon: const Icon(Icons.edit_outlined),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Header
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      child: Text(
                        lab.name.isNotEmpty ? lab.name[0].toUpperCase() : 'L',
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lab.name,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star_rate_rounded, size: 18),
                              const SizedBox(width: 4),
                              Text(
                                lab.profile.averageRating.toStringAsFixed(2),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // About
                if (lab.profile.about.isNotEmpty) ...[
                  Text(
                    'lab.profile.about'.tr(),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(lab.profile.about),
                  const SizedBox(height: 16),
                ],

                // Services / price list (demo)
                Text(
                  'lab.profile.priceList'.tr(),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                _PriceRow('lab.profile.price.zirconia'.tr(), '£120–£180'),
                _PriceRow('lab.profile.price.emax'.tr(), '£160–£220'),
                _PriceRow('lab.profile.price.nightGuard'.tr(), '£70–£100'),
                const SizedBox(height: 16),

                // Gallery (demo)
                Text(
                  'lab.profile.gallery'.tr(),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(
                    4,
                    (i) => Container(
                      width: 140,
                      height: 90,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHighest,
                      ),
                      child: const Icon(Icons.image, size: 32),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        }

        final labUserAsync = ref.watch(userByIdProvider(labId!));

        return labUserAsync.when(
          data: (lab) {
            if (lab == null) {
              return Scaffold(
                appBar: AppBar(title: Text('lab.profile.title'.tr())),
                body: Center(child: Text('lab.profile.notFound'.tr())),
              );
            }

            return Scaffold(
              appBar: AppBar(
                title: Text('lab.profile.title'.tr()),
                actions: [
                  ...appActions(
                    context,
                    ref,
                    includeInbox: true,
                    includeMap: true,
                    includeChat: true,
                  ),
                ],
              ),
              body: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Header
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        child: Text(
                          lab.name.isNotEmpty ? lab.name[0].toUpperCase() : 'L',
                          style: const TextStyle(fontSize: 22),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lab.name,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.star_rate_rounded, size: 18),
                                const SizedBox(width: 4),
                                Text(
                                  lab.profile.averageRating.toStringAsFixed(2),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // About
                  if (lab.profile.about.isNotEmpty) ...[
                    Text(
                      'lab.profile.about'.tr(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(lab.profile.about),
                    const SizedBox(height: 16),
                  ],

                  // Services / price list (demo)
                  Text(
                    'lab.profile.priceList'.tr(),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  _PriceRow('lab.profile.price.zirconia'.tr(), '£120–£180'),
                  _PriceRow('lab.profile.price.emax'.tr(), '£160–£220'),
                  _PriceRow('lab.profile.price.nightGuard'.tr(), '£70–£100'),
                  const SizedBox(height: 16),

                  // Gallery (demo)
                  Text(
                    'lab.profile.gallery'.tr(),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(
                      4,
                      (i) => Container(
                        width: 140,
                        height: 90,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Theme.of(
                            context,
                          ).colorScheme.surfaceContainerHighest,
                        ),
                        child: const Icon(Icons.image, size: 32),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  FilledButton.icon(
                    onPressed: () {
                      context.push('/labs/${lab.id}/confirm');
                    },
                    icon: const Icon(Icons.biotech_outlined),
                    label: Text('lab.profile.requestThisLab'.tr()),
                  ),
                ],
              ),
            );
          },
          error: (e, st) => Scaffold(body: Center(child: Text('common.error'.tr()))),
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
        );
      },
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow(this.name, this.price);
  final String name;
  final String price;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.payments_outlined),
      title: Text(name),
      trailing: Text(
        price,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
