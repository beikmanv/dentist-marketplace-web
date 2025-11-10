import 'package:json_annotation/json_annotation.dart';

part 'material_item.g.dart';

@JsonSerializable(explicitToJson: true)
class MaterialItem {
  final String id;
  final String name;

  const MaterialItem(this.id, this.name);

  factory MaterialItem.fromJson(Map<String, dynamic> json) =>
      _$MaterialItemFromJson(json);

  Map<String, dynamic> toJson() => _$MaterialItemToJson(this);
}
