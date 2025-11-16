import 'package:dental_marketplace_models/models/material.dart';
import 'package:dental_marketplace_models/repositories/material_repository.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:dental_marketplace_mvp/shared/catalog/data/catalog_models.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'material_providers.g.dart';

final rawJson = rootBundle.loadString('assets/material_categories.json');

@riverpod
Future<MaterialRepository> materialRepository(Ref ref) async {
  final json = await rawJson;
  return MaterialRepository(rawJson: json);
}

@Riverpod(dependencies: [materialRepository])
List<Material> materials(Ref ref) {
  final repoAsync = ref.watch(materialRepositoryProvider);

  return repoAsync.when(
    data: (repo) => repo.loadMaterials(),
    error: (_, _) => [],
    loading: () => [],
  );
}

@Riverpod(dependencies: [materialRepository])
List<MaterialTreeNode> materialsTree(Ref ref) {
  final repoAsync = ref.watch(materialRepositoryProvider);

  return repoAsync.when(
    data: (repo) => repo.loadTree(),
    error: (_, _) => [],
    loading: () => [],
  );
}

@Riverpod(dependencies: [materialRepository, locale])
List<Material> normalizedMaterials(Ref ref, List<CatalogMaterial> items) {
  final repoAsync = ref.watch(materialRepositoryProvider);
  final lang = ref.watch(localeProvider.select((loc) => loc.languageCode));

  return repoAsync.when(
    data: (repo) => repo.normalizeToMaterials(items: items, idOf: (item) => item.id, nameOf: (item) => item.name.toMap(), lang: lang),
    error: (_, _) => [],
    loading: () => [],
  );
}
