// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaterialSku _$MaterialSkuFromJson(Map<String, dynamic> json) => _MaterialSku(
  skuId: json['skuId'] as String,
  name: Map<String, String>.from(json['name'] as Map),
);

Map<String, dynamic> _$MaterialSkuToJson(_MaterialSku instance) =>
    <String, dynamic>{'skuId': instance.skuId, 'name': instance.name};

_Material _$MaterialFromJson(Map<String, dynamic> json) => _Material(
  id: json['id'] as String,
  itemId: json['itemId'] as String,
  name: Map<String, String>.from(json['name'] as Map),
  skus: (json['skus'] as List<dynamic>)
      .map((e) => MaterialSku.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  parentId: json['parentId'] as String?,
);

Map<String, dynamic> _$MaterialToJson(_Material instance) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'name': instance.name,
  'skus': instance.skus.map((e) => e.toJson()).toList(),
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'parentId': instance.parentId,
};
