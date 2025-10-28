// lib/features/dentist/dentist_home_screen.dart
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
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

class _HeroCard extends ConsumerWidget {
  const _HeroCard({required this.isWide});
  final bool isWide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final heroImage = ref.watch(heroImageProvider);
    final heroBytes = ref.watch(heroImageBytesProvider);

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
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),

          // right: simple hero panel
          Flexible(
            flex: 3,
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                children: [
                  // Dark gradient background
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Theme.of(context).colorScheme.primary.withOpacity(.85),
                          Theme.of(context).colorScheme.secondary.withOpacity(.85),
                        ],
                      ),
                    ),
                  ),
                  // Show custom image if available, else truck icon
                  Builder(builder: (context) {
                    final image = ref.watch(heroImageProvider);
                    final bytes = ref.watch(heroImageBytesProvider);
                    Widget content;
                    if (bytes != null && bytes.isNotEmpty) {
                      content = Image.memory(bytes, fit: BoxFit.contain);
                    } else if (image != null && image.isNotEmpty) {
                      content = image.startsWith('http')
                          ? Image.network(image, fit: BoxFit.contain)
                          : Image.asset(image, fit: BoxFit.contain);
                    } else {
                      content = const Icon(Icons.local_shipping_rounded, size: 120, color: Colors.white);
                    }
                    return Center(child: content);
                  }),
                  // Tooth badge
                  const Positioned(
                    right: 28,
                    bottom: 28,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white,
                      child: Text('🦷', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  // Tap overlay to select/clear image
                  Positioned.fill(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () async {
                          final ctrl = TextEditingController(text: ref.read(heroImageProvider) ?? '');
                          final action = await showModalBottomSheet<String>(
                            context: context,
                            showDragHandle: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                            ),
                            builder: (_) => SafeArea(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Hero image', style: TextStyle(fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 12),
                                    TextField(
                                      controller: ctrl,
                                      decoration: const InputDecoration(
                                        labelText: 'Paste image URL or asset path',
                                        hintText: 'https://... or assets/images/hero.png',
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        ElevatedButton.icon(
                                          onPressed: () => Navigator.pop(context, 'upload'),
                                          icon: const Icon(Icons.upload_file),
                                          label: const Text('Upload from device'),
                                        ),
                                        const SizedBox(width: 12),
                                        OutlinedButton.icon(
                                          onPressed: () => Navigator.pop(context, 'save'),
                                          icon: const Icon(Icons.save),
                                          label: const Text('Use image'),
                                        ),
                                        const SizedBox(width: 12),
                                        OutlinedButton.icon(
                                          onPressed: () => Navigator.pop(context, 'clear'),
                                          icon: const Icon(Icons.delete_outline),
                                          label: const Text('Clear'),
                                        ),
                                        const SizedBox(width: 12),
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, null),
                                          child: const Text('Cancel'),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                          if (action == 'upload') {
                            try {
                              final result = await FilePicker.platform.pickFiles(
                                type: FileType.image,
                                withData: true,
                                allowMultiple: false,
                              );
                              if (result == null || result.files.isEmpty) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('No image selected')),
                                  );
                                }
                              } else {
                                final file = result.files.first;
                                Uint8List? pickedBytes = file.bytes;

                                // Fallback: try readStream if bytes are null
                                if (pickedBytes == null && file.readStream != null) {
                                  final chunks = <int>[];
                                  await for (final chunk in file.readStream!) {
                                    chunks.addAll(chunk);
                                  }
                                  pickedBytes = Uint8List.fromList(chunks);
                                }

                                if (pickedBytes != null && pickedBytes.isNotEmpty) {
                                  ref.read(heroImageBytesProvider.notifier).state = pickedBytes;
                                  // Clear URL/asset if previously set
                                  ref.read(heroImageProvider.notifier).state = null;
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Image loaded')),
                                    );
                                  }
                                } else {
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Could not read image data')),
                                    );
                                  }
                                  debugPrint('FilePicker returned file with no bytes and no readable stream.');
                                }
                              }
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Image pick failed: $e')),
                                );
                              }
                              debugPrint('FilePicker error: $e');
                            }
                          } else if (action == 'save') {
                            ref.read(heroImageProvider.notifier).state = ctrl.text.trim();
                            // Clear bytes if switching to URL/asset
                            ref.read(heroImageBytesProvider.notifier).state = null;
                          } else if (action == 'clear') {
                            ref.read(heroImageProvider.notifier).state = null;
                            ref.read(heroImageBytesProvider.notifier).state = null;
                          }
                        },
                      ),
                    ),
                  ),
                ],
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