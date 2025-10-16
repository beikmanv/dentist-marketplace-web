import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../data/models.dart';
import '../../data/mock_repo.dart';

class PublicProfileScreen extends ConsumerWidget {
  const PublicProfileScreen({super.key, required this.userId});
  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final user = repo.users.firstWhere((u) => u.id == userId);

    final services = repo.labServices[userId] ?? const <LabService>[];
    final portfolio = repo.labPortfolio[userId] ?? const <PortfolioCase>[];

    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('★ ${user.rating.toStringAsFixed(1)}', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (user.about != null) Text(user.about!),
          const SizedBox(height: 16),
          if (services.isNotEmpty) ...[
            Text('Services / Prices', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            ...services.map((s) => Card(
              child: ListTile(
                leading: const Icon(Icons.price_check),
                title: Text(s.name),
                trailing: Text('₺${s.price.toStringAsFixed(0)}'),
              ),
            )),
            const SizedBox(height: 16),
          ],
          if (portfolio.isNotEmpty) ...[
            Text('Portfolio', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: portfolio
                  .expand((c) => c.photos.map((url) => ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(url, width: 240, height: 135, fit: BoxFit.cover),
              )))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
