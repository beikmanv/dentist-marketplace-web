import 'package:flutter/widgets.dart';

/// Bilingual name holder (from JSON: {"en": "...", "tr": "..."})
class L10nName {
  final String en;
  final String tr;
  const L10nName({required this.en, required this.tr});

  String label(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode.toLowerCase();
    return code == 'tr' ? tr : en;
  }

  factory L10nName.fromJson(Map<String, dynamic> json) {
    final m = json['name'] as Map<String, dynamic>;
    return L10nName(
      en: (m['en'] as String?)?.trim() ?? '',
      tr: (m['tr'] as String?)?.trim() ?? '',
    );
  }
}

class MaterialItem {
  final String id;
  final L10nName name;
  const MaterialItem({required this.id, required this.name});

  factory MaterialItem.fromJson(Map<String, dynamic> json) => MaterialItem(
    id: json['id'] as String,
    name: L10nName.fromJson(json),
  );
}

class SubCategory {
  final String id;
  final L10nName name;
  final List<MaterialItem> materials;
  const SubCategory({required this.id, required this.name, required this.materials});

  factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
    id: json['id'] as String,
    name: L10nName.fromJson(json),
    materials: ((json['children'] as List?) ?? [])
        .map((e) => MaterialItem.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
  );
}

class Category {
  final String id;
  final L10nName name;
  final List<SubCategory> subcategories;
  const Category({required this.id, required this.name, required this.subcategories});

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as String,
    name: L10nName.fromJson(json),
    subcategories: ((json['children'] as List?) ?? [])
        .map((e) => SubCategory.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
  );
}
