import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'catalog_models.dart';

abstract class CatalogRepo {
  Future<List<Category>> fetchAll();
}

class AssetCatalogRepo implements CatalogRepo {
  final String assetPath;
  const AssetCatalogRepo({this.assetPath = 'assets/material_categories.json'});

  @override
  Future<List<Category>> fetchAll() async {
    final raw = await rootBundle.loadString(assetPath);
    final list = jsonDecode(raw) as List;
    return list.map((e) => Category.fromJson(e as Map<String, dynamic>)).toList();
  }
}
