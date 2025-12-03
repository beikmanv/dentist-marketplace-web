import 'package:dental_marketplace_models/schema.dart';
import 'package:dental_marketplace_models/models/material.dart';

class MaterialRepository {
  Stream<List<Material>> streamMaterials() {
    return db.materials.stream;
  }

  Stream<Material?> streamMaterialById(String id) {
    return db.materials(id).stream;
  }

  Stream<List<MaterialTree>> streamGroupedMaterials() {
    return db.materials.stream.map((s) {
      // Index by id for quick lookup
      final byId = {for (var m in s) m.id: m};

      // Build adjacency list of children
      final childrenOf = <String, List<Material>>{};
      for (var m in s) {
        if (m.parentId != null) {
          childrenOf.putIfAbsent(m.parentId!, () => []).add(m);
        }
      }

      // Recursive constructor
      MaterialTree buildTree(Material node) {
        final children = childrenOf[node.id] ?? [];
        return MaterialTree(item: node, children: children.map(buildTree).toList());
      }

      // Items with no parentId or parent not found
      final roots = s.where(
        (m) => m.parentId == null || !byId.containsKey(m.parentId),
      );

      // Build a tree for each root
      return roots.map(buildTree).toList();
    });
  }
}
