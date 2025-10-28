import 'package:flutter/widgets.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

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

class SubCategory {
  final String id;
  final L10nName name;
  final List<CatalogMaterial> materials;
  const SubCategory({required this.id, required this.name, required this.materials});

  factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
    id: json['id'] as String,
    name: L10nName.fromJson(json),
    materials: ((json['children'] as List?) ?? [])
        .map((e) => CatalogMaterial.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
  );
}

class Category {
  final String id;
  final Localized name;
  final List<SubCategory> children;
  Category({required this.id, required this.name, required this.children});

  factory Category.fromJson(Map<String, dynamic> j) => Category(
    id: j['id'] as String,
    name: Localized.fromJson(j['name'] as Map<String, dynamic>),
    children: (j['children'] as List<dynamic>? ?? const [])
        .map((e) => SubCategory.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

/// Localized label blob: { "en": "...", "tr": "..." }
class Localized {
  final String en;
  final String tr;
  const Localized({required this.en, required this.tr});

  factory Localized.fromJson(Map<String, dynamic> j) =>
      Localized(en: j['en'] as String, tr: j['tr'] as String);

  String text(String code) => code.startsWith('tr') ? tr : en;
}

/// A concrete purchasable SKU under a material (auto-mocked if missing)
class CatalogSku {
  final String id;           // unique within material
  final Localized name;      // e.g. "A2", "500 g", "Pack of 10"
  const CatalogSku({required this.id, required this.name});
}

/// A catalog material (has 1+ SKUs)
class CatalogMaterial {
  final String id;
  final Localized name;
  final List<CatalogSku> skus;

  CatalogMaterial({required this.id, required this.name, required this.skus});

  factory CatalogMaterial.fromJson(Map<String, dynamic> j) {
    final name = Localized.fromJson(j['name'] as Map<String, dynamic>);
    final List<CatalogSku> parsed = (j['items'] as List<dynamic>? ?? const [])
        .map((e) {
      final m = e as Map<String, dynamic>;
      return CatalogSku(
        id: m['id'] as String,
        name: Localized.fromJson(m['name'] as Map<String, dynamic>),
      );
    }).toList();

    // If no explicit SKUs in JSON — auto-mock a few sensible variants.
    final skus = parsed.isNotEmpty ? parsed : _mockSkusFor(name);
    return CatalogMaterial(id: j['id'] as String, name: name, skus: skus);
  }

  static List<CatalogSku> _mockSkusFor(Localized matName) {
    // A tiny heuristic: pick a pattern based on the English name
    final n = matName.en.toLowerCase();
    List<Map<String, String>> labels;
    if (n.contains('alginate')) {
      labels = [
        {'id': '250g', 'en': '250 g', 'tr': '250 g'},
        {'id': '500g', 'en': '500 g', 'tr': '500 g'},
        {'id': '1kg',  'en': '1 kg',  'tr': '1 kg'},
      ];
    } else if (n.contains('bur') || n.contains('contra') || n.contains('air')) {
      labels = [
        {'id': 'pack5',  'en': 'Pack of 5',  'tr': '5’li Paket'},
        {'id': 'pack10', 'en': 'Pack of 10', 'tr': '10’lu Paket'},
      ];
    } else if (n.contains('composite')) {
      labels = [
        {'id': 'A1', 'en': 'Shade A1', 'tr': 'A1 Ton'},
        {'id': 'A2', 'en': 'Shade A2', 'tr': 'A2 Ton'},
        {'id': 'A3', 'en': 'Shade A3', 'tr': 'A3 Ton'},
      ];
    } else {
      labels = [
        {'id': 'std', 'en': 'Standard', 'tr': 'Standart'},
        {'id': 'xl',  'en': 'XL',       'tr': 'XL'},
      ];
    }
    // Keep deterministic order for stable UI (no shuffle)
    return labels
        .map((l) => CatalogSku(
              id: l['id']!,
              name: Localized(en: l['en']!, tr: l['tr']!),
            ))
        .toList(growable: false);
  }
}

extension L10nNameX on L10nName {
  /// Returns localized text based on current locale.
  String text(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return code.startsWith('tr') ? this.tr : this.en;
  }
}
