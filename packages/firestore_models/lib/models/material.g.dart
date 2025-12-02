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
  'name': instance.name,
  'skus': instance.skus.map((e) => e.toJson()).toList(),
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'parentId': instance.parentId,
};

_MaterialOrder _$MaterialOrderFromJson(Map<String, dynamic> json) =>
    _MaterialOrder(
      itemId: json['itemId'] as String,
      itemName: Map<String, String>.from(json['itemName'] as Map),
      skuId: json['skuId'] as String,
      skuName: Map<String, String>.from(json['skuName'] as Map),
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$MaterialOrderToJson(_MaterialOrder instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'itemName': instance.itemName,
      'skuId': instance.skuId,
      'skuName': instance.skuName,
      'quantity': instance.quantity,
    };

_MaterialTree _$MaterialTreeFromJson(Map<String, dynamic> json) =>
    _MaterialTree(
      item: Material.fromJson(json['item'] as Map<String, dynamic>),
      children: (json['children'] as List<dynamic>)
          .map((e) => MaterialTree.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MaterialTreeToJson(_MaterialTree instance) =>
    <String, dynamic>{
      'item': instance.item.toJson(),
      'children': instance.children.map((e) => e.toJson()).toList(),
    };

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

/// Patch builder for `MaterialSku` model
class MaterialSkuPatchBuilder<$$T extends MaterialSku?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `MaterialSku`
  MaterialSkuPatchBuilder({required super.toJson, super.field});

  /// Update skuId field `String`
  late final PatchBuilder<String, String> skuId = PatchBuilder(
    field: path.append('skuId'),
    toJson: (value) => (value as String),
  );

  /// Update name field `Map<String, String>`
  late final DartMapFieldUpdate<Map<String, String>, String, String, String>
  name = DartMapFieldUpdate(
    field: path.append('name'),
    keyToJson: (value) => (value as String),
    valueToJson: (value) => (value as String),
  );
}

/// Generated FilterBuilder for `MaterialSku`
class MaterialSkuFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `MaterialSku`
  MaterialSkuFilterBuilder({super.field});

  /// Filter by skuId
  late final ComparableFilterField<String> skuId =
      ComparableFilterField<String>(
        field: path.append('skuId'),
        toJson: (value) => (value as String),
      );

  /// Filter by name
  late final MapFilterField<Map<String, String>, String, String, String> name =
      MapFilterField<Map<String, String>, String, String, String>(
        field: path.append('name'),
        toJson: (value) => mapToJson(
          value,
          (value) => (value as String),
          (value) => (value as String),
        ),
        keyToJson: (value) => (value as String),
        valueToJson: (value) => (value as String),
      );
}

/// Generated RootFilterBuilder for `MaterialSku`
class MaterialSkuFilterBuilderRoot extends MaterialSkuFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `MaterialSku`
  MaterialSkuFilterBuilderRoot();
}

/// Generated OrderByBuilder for `MaterialSku`
class MaterialSkuOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  MaterialSkuOrderByBuilder({required super.context, super.field});

  /// Access nested skuId for ordering
  late final OrderByField<String> skuId = OrderByField<String>(
    field: path.append('skuId'),
    context: $context,
  );

  /// Access nested name for ordering
  late final OrderByField<Map<String, String>> name =
      OrderByField<Map<String, String>>(
        field: path.append('name'),
        context: $context,
      );
}

/// Generated AggregateFieldSelector for `MaterialSku`
class MaterialSkuAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  MaterialSkuAggregateFieldSelector({required super.context, super.field});
}

/// Generated AggregateFieldSelector for `MaterialSku`
class MaterialSkuAggregateBuilderRoot extends MaterialSkuAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  MaterialSkuAggregateBuilderRoot({required super.context, super.field});
}

/// Patch builder for `Material` model
class MaterialPatchBuilder<$$T extends Material?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `Material`
  MaterialPatchBuilder({required super.toJson, super.field});

  /// Update id field `String`
  late final PatchBuilder<String, String> id = PatchBuilder(
    field: path.append('id'),
    toJson: (value) => (value as String),
  );

  /// Update name field `Map<String, String>`
  late final DartMapFieldUpdate<Map<String, String>, String, String, String>
  name = DartMapFieldUpdate(
    field: path.append('name'),
    keyToJson: (value) => (value as String),
    valueToJson: (value) => (value as String),
  );

  /// Update skus field `List<MaterialSku>`
  late final ListFieldUpdate<
    List<MaterialSku>,
    MaterialSku,
    Map<String, dynamic>
  >
  skus = ListFieldUpdate(
    field: path.append('skus'),
    elementToJson: (value) => (value.toJson() as Map<String, dynamic>),
  );

  /// Update createdAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> createdAt = DateTimeFieldUpdate(
    field: path.append('createdAt'),
  );

  /// Update updatedAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> updatedAt = DateTimeFieldUpdate(
    field: path.append('updatedAt'),
  );

  /// Update parentId field `String?`
  late final PatchBuilder<String?, String?> parentId = PatchBuilder(
    field: path.append('parentId'),
    toJson: (value) => (value as String?),
  );
}

/// Generated FilterBuilder for `Material`
class MaterialFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `Material`
  MaterialFilterBuilder({super.field});

  /// Filter by id
  late final ComparableFilterField<String> id = ComparableFilterField<String>(
    field: FieldPath.documentId,
    toJson: (value) => (value as String),
  );

  /// Filter by name
  late final MapFilterField<Map<String, String>, String, String, String> name =
      MapFilterField<Map<String, String>, String, String, String>(
        field: path.append('name'),
        toJson: (value) => mapToJson(
          value,
          (value) => (value as String),
          (value) => (value as String),
        ),
        keyToJson: (value) => (value as String),
        valueToJson: (value) => (value as String),
      );

  /// Filter by skus
  late final ArrayFilterField<
    List<MaterialSku>,
    MaterialSku,
    Map<String, dynamic>
  >
  skus = ArrayFilterField<List<MaterialSku>, MaterialSku, Map<String, dynamic>>(
    field: path.append('skus'),
    toJson: (value) =>
        listToJson(value, (value) => (value.toJson() as Map<String, dynamic>)),
    elementToJson: (value) => (value.toJson() as Map<String, dynamic>),
  );

  /// Filter by createdAt
  late final ComparableFilterField<DateTime?> createdAt =
      ComparableFilterField<DateTime?>(
        field: path.append('createdAt'),
        toJson: (value) =>
            value == null ? null : const DateTimeConverter().toJson(value!),
      );

  /// Filter by updatedAt
  late final ComparableFilterField<DateTime?> updatedAt =
      ComparableFilterField<DateTime?>(
        field: path.append('updatedAt'),
        toJson: (value) =>
            value == null ? null : const DateTimeConverter().toJson(value!),
      );

  /// Filter by parentId
  late final ComparableFilterField<String?> parentId =
      ComparableFilterField<String?>(
        field: path.append('parentId'),
        toJson: (value) => (value as String?),
      );
}

/// Generated RootFilterBuilder for `Material`
class MaterialFilterBuilderRoot extends MaterialFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `Material`
  MaterialFilterBuilderRoot();
}

/// Generated OrderByBuilder for `Material`
class MaterialOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  MaterialOrderByBuilder({required super.context, super.field});

  /// Access nested id for ordering
  late final OrderByField<String> id = OrderByField<String>(
    field: FieldPath.documentId,
    context: $context,
  );

  /// Access nested name for ordering
  late final OrderByField<Map<String, String>> name =
      OrderByField<Map<String, String>>(
        field: path.append('name'),
        context: $context,
      );

  /// Access nested skus for ordering
  late final OrderByField<List<MaterialSku>> skus =
      OrderByField<List<MaterialSku>>(
        field: path.append('skus'),
        context: $context,
      );

  /// Access nested createdAt for ordering
  late final OrderByField<DateTime?> createdAt = OrderByField<DateTime?>(
    field: path.append('createdAt'),
    context: $context,
  );

  /// Access nested updatedAt for ordering
  late final OrderByField<DateTime?> updatedAt = OrderByField<DateTime?>(
    field: path.append('updatedAt'),
    context: $context,
  );

  /// Access nested parentId for ordering
  late final OrderByField<String?> parentId = OrderByField<String?>(
    field: path.append('parentId'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Material`
class MaterialAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  MaterialAggregateFieldSelector({required super.context, super.field});
}

/// Generated AggregateFieldSelector for `Material`
class MaterialAggregateBuilderRoot extends MaterialAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  MaterialAggregateBuilderRoot({required super.context, super.field});
}

/// Patch builder for `MaterialOrder` model
class MaterialOrderPatchBuilder<$$T extends MaterialOrder?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `MaterialOrder`
  MaterialOrderPatchBuilder({required super.toJson, super.field});

  /// Update itemId field `String`
  late final PatchBuilder<String, String> itemId = PatchBuilder(
    field: path.append('itemId'),
    toJson: (value) => (value as String),
  );

  /// Update itemName field `Map<String, String>`
  late final DartMapFieldUpdate<Map<String, String>, String, String, String>
  itemName = DartMapFieldUpdate(
    field: path.append('itemName'),
    keyToJson: (value) => (value as String),
    valueToJson: (value) => (value as String),
  );

  /// Update skuId field `String`
  late final PatchBuilder<String, String> skuId = PatchBuilder(
    field: path.append('skuId'),
    toJson: (value) => (value as String),
  );

  /// Update skuName field `Map<String, String>`
  late final DartMapFieldUpdate<Map<String, String>, String, String, String>
  skuName = DartMapFieldUpdate(
    field: path.append('skuName'),
    keyToJson: (value) => (value as String),
    valueToJson: (value) => (value as String),
  );

  /// Update quantity field `int`
  late final NumericFieldUpdate<int> quantity = NumericFieldUpdate(
    field: path.append('quantity'),
  );
}

/// Generated FilterBuilder for `MaterialOrder`
class MaterialOrderFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `MaterialOrder`
  MaterialOrderFilterBuilder({super.field});

  /// Filter by itemId
  late final ComparableFilterField<String> itemId =
      ComparableFilterField<String>(
        field: path.append('itemId'),
        toJson: (value) => (value as String),
      );

  /// Filter by itemName
  late final MapFilterField<Map<String, String>, String, String, String>
  itemName = MapFilterField<Map<String, String>, String, String, String>(
    field: path.append('itemName'),
    toJson: (value) => mapToJson(
      value,
      (value) => (value as String),
      (value) => (value as String),
    ),
    keyToJson: (value) => (value as String),
    valueToJson: (value) => (value as String),
  );

  /// Filter by skuId
  late final ComparableFilterField<String> skuId =
      ComparableFilterField<String>(
        field: path.append('skuId'),
        toJson: (value) => (value as String),
      );

  /// Filter by skuName
  late final MapFilterField<Map<String, String>, String, String, String>
  skuName = MapFilterField<Map<String, String>, String, String, String>(
    field: path.append('skuName'),
    toJson: (value) => mapToJson(
      value,
      (value) => (value as String),
      (value) => (value as String),
    ),
    keyToJson: (value) => (value as String),
    valueToJson: (value) => (value as String),
  );

  /// Filter by quantity
  late final ComparableFilterField<int> quantity = ComparableFilterField<int>(
    field: path.append('quantity'),
    toJson: (value) => (value as int),
  );
}

/// Generated RootFilterBuilder for `MaterialOrder`
class MaterialOrderFilterBuilderRoot extends MaterialOrderFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `MaterialOrder`
  MaterialOrderFilterBuilderRoot();
}

/// Generated OrderByBuilder for `MaterialOrder`
class MaterialOrderOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  MaterialOrderOrderByBuilder({required super.context, super.field});

  /// Access nested itemId for ordering
  late final OrderByField<String> itemId = OrderByField<String>(
    field: path.append('itemId'),
    context: $context,
  );

  /// Access nested itemName for ordering
  late final OrderByField<Map<String, String>> itemName =
      OrderByField<Map<String, String>>(
        field: path.append('itemName'),
        context: $context,
      );

  /// Access nested skuId for ordering
  late final OrderByField<String> skuId = OrderByField<String>(
    field: path.append('skuId'),
    context: $context,
  );

  /// Access nested skuName for ordering
  late final OrderByField<Map<String, String>> skuName =
      OrderByField<Map<String, String>>(
        field: path.append('skuName'),
        context: $context,
      );

  /// Access nested quantity for ordering
  late final OrderByField<int> quantity = OrderByField<int>(
    field: path.append('quantity'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `MaterialOrder`
class MaterialOrderAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  MaterialOrderAggregateFieldSelector({required super.context, super.field});

  /// quantity field for aggregation
  late final AggregateField<int> quantity = AggregateField<int>(
    field: path.append('quantity'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `MaterialOrder`
class MaterialOrderAggregateBuilderRoot
    extends MaterialOrderAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  MaterialOrderAggregateBuilderRoot({required super.context, super.field});
}
