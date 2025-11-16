import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'material.freezed.dart';
part 'material.g.dart';

@freezed
@firestoreOdm
abstract class Material with _$Material {
  const factory Material({
    required String id,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    @DocumentIdField() required String docId,
  }) = _Material;

  factory Material.fromJson(Map<String, dynamic> json) => _$MaterialFromJson(json);
}

class MaterialTreeNode {
  final Material material;
  final List<MaterialTreeNode> children;

  const MaterialTreeNode({
    required this.material,
    required this.children,
  });
}