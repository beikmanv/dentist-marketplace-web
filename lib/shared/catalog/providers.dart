import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/catalog_models.dart';
import 'data/catalog_repo.dart';

final catalogRepoProvider = Provider<CatalogRepo>((_) => const AssetCatalogRepo());
final catalogProvider = FutureProvider<List<Category>>(
      (ref) => ref.read(catalogRepoProvider).fetchAll(),
);
