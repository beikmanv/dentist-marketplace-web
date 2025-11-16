import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'models.dart';

class MaterialNode {
  final String id;
  final Map<String, String> name;
  final List<MaterialNode> children;
  MaterialNode({required this.id, required this.name, required this.children});

  factory MaterialNode.fromJson(Map<String, dynamic> j) => MaterialNode(
    id: j['id'] as String,
    name: Map<String, String>.from(j['name'] as Map),
    children: (j['children'] as List<dynamic>? ?? [])
        .map((c) => MaterialNode.fromJson(c as Map<String, dynamic>))
        .toList(),
  );
}

Future<List<MaterialItem>> loadAllMaterials({String locale = 'en'}) async {
  final raw = await rootBundle.loadString('assets/material_categories.json');
  final data = jsonDecode(raw) as List<dynamic>;
  final nodes = data.map((e) => MaterialNode.fromJson(e)).toList();

  final out = <MaterialItem>[];

  void walk(MaterialNode n) {
    if (n.children.isEmpty) {
      out.add(MaterialItem(n.id, n.name[locale] ?? n.name['en'] ?? n.id));
    } else {
      for (final c in n.children) {
        walk(c);
      }
    }
  }

  for (final n in nodes) {
    walk(n);
  }
  return out;
}