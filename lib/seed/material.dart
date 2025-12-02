import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:googleapis/firestore/v1.dart';

part 'material.freezed.dart';
part 'material.g.dart';

/// Pure Dart models for CLI compatability

@freezed
abstract class MaterialSku with _$MaterialSku {
  const factory MaterialSku({
    required String skuId,
    required Map<String, String> name,
  }) = _MaterialSku;

  factory MaterialSku.fromJson(Map<String, dynamic> json) =>
      _$MaterialSkuFromJson(json);
}

@freezed
abstract class Material with _$Material {
  const factory Material({
    required String id,
    required String itemId,
    required Map<String, String> name,
    required List<MaterialSku> skus,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? parentId,
  }) = _Material;

  factory Material.fromJson(Map<String, dynamic> json) =>
      _$MaterialFromJson(json);
}

Map<String, dynamic> _toValueJson(dynamic value) {
  if (value == null) return {'nullValue': value};
  if (value is bool) return {'booleanValue': value};
  if (value is int) return {'integerValue': value.toString()};
  if (value is double) return {'doubleValue': value};
  if (value is String) return {'stringValue': value};
  if (value is DateTime) {
    return {'timestampValue': value.toUtc().toIso8601String()};
  }
  if (value is List) {
    return {
      'arrayValue': {'values': value.map(_toValueJson).toList()},
    };
  }
  if (value is Map) {
    return {
      'mapValue': {'fields': _toMapValueJson(value as Map<String, dynamic>)},
    };
  }
  throw ArgumentError('Unsupported value type: ${value.runtimeType}');
}

Map<String, dynamic> _toMapValueJson(Map<String, dynamic> data) {
  return {for (var e in data.entries) e.key: _toValueJson(e.value)};
}

Map<String, Value> toFields(Map<String, dynamic> data) {
  return {
    for (var e in data.entries) e.key: Value.fromJson(_toValueJson(e.value)),
  };
}

List<MaterialSku> computeSkus(String name, String itemId) {
  final n = name.toLowerCase();
  List<Map<String, String>> labels;

  if (n.contains('alginate')) {
    labels = [
      {'id': '250g', 'en': '250 g', 'tr': '250 g'},
      {'id': '500g', 'en': '500 g', 'tr': '500 g'},
      {'id': '1kg', 'en': '1 kg', 'tr': '1 kg'},
    ];
  } else if (n.contains('bur') || n.contains('contra') || n.contains('air')) {
    labels = [
      {'id': 'pack5', 'en': 'Pack of 5', 'tr': '5’li Paket'},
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
      {'id': 'xl', 'en': 'XL', 'tr': 'XL'},
    ];
  }

  return labels
      .map(
        (l) => MaterialSku(
          skuId: l['id']!,
          name: {'en': l['en']!, 'tr': l['tr']!},
        ),
      )
      .toList();
}

List<Material> flatten(List<dynamic> nodes, {String? parentId}) {
  final List<Material> output = [];

  for (final node in nodes) {
    final id = node['id'] as String;
    final Map<String, dynamic> name = Map<String, dynamic>.from(node['name']);

    final skus = computeSkus(name['en'] ?? id, id);

    final material = Material(
      id: id,
      itemId: id,
      name: name.map((k, v) => MapEntry(k, v.toString())),
      parentId: parentId,
      skus: skus,
      createdAt: DateTime.timestamp(),
      updatedAt: DateTime.timestamp(),
    );

    output.add(material);

    if (node['children'] != null) {
      output.addAll(flatten(node['children'], parentId: id));
    }
  }

  return output;
}
