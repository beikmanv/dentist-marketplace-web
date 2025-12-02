import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'material.freezed.dart';
part 'material.g.dart';

@freezed
@firestoreOdm
abstract class MaterialSku with _$MaterialSku {
  const factory MaterialSku({
    required String skuId,
    required Map<String, String> name,
  }) = _MaterialSku;

  factory MaterialSku.fromJson(Map<String, dynamic> json) =>
      _$MaterialSkuFromJson(json);
}

@freezed
@firestoreOdm
abstract class Material with _$Material {
  const factory Material({
    @DocumentIdField() required String id,
    required Map<String, String> name,
    required List<MaterialSku> skus,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? parentId,
  }) = _Material;

  factory Material.fromJson(Map<String, dynamic> json) =>
      _$MaterialFromJson(json);
}

@freezed
@firestoreOdm
abstract class MaterialOrder with _$MaterialOrder {
  const factory MaterialOrder({
    required String itemId,
    required Map<String, String> itemName,
    required String skuId,
    required Map<String, String> skuName,
    required int quantity,
  }) = _MaterialOrder;

  factory MaterialOrder.fromJson(Map<String, dynamic> json) =>
      _$MaterialOrderFromJson(json);
}

@freezed
abstract class MaterialTree with _$MaterialTree {
  const factory MaterialTree({
    required Material item,
    required List<MaterialTree> children,
  }) = _MaterialTree;

  factory MaterialTree.fromJson(Map<String, dynamic> json) =>
      _$MaterialTreeFromJson(json);
}