// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Material _$MaterialFromJson(Map<String, dynamic> json) => _Material(
  id: json['id'] as String,
  name: json['name'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  docId: json['docId'] as String,
);

Map<String, dynamic> _$MaterialToJson(_Material instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'docId': instance.docId,
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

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

  /// Update name field `String`
  late final PatchBuilder<String, String> name = PatchBuilder(
    field: path.append('name'),
    toJson: (value) => (value as String),
  );

  /// Update createdAt field `DateTime`
  late final DateTimeFieldUpdate<DateTime> createdAt = DateTimeFieldUpdate(
    field: path.append('createdAt'),
  );

  /// Update updatedAt field `DateTime`
  late final DateTimeFieldUpdate<DateTime> updatedAt = DateTimeFieldUpdate(
    field: path.append('updatedAt'),
  );

  /// Update docId field `String`
  late final PatchBuilder<String, String> docId = PatchBuilder(
    field: path.append('docId'),
    toJson: (value) => (value as String),
  );
}

/// Generated FilterBuilder for `Material`
class MaterialFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `Material`
  MaterialFilterBuilder({super.field});

  /// Filter by id
  late final ComparableFilterField<String> id = ComparableFilterField<String>(
    field: path.append('id'),
    toJson: (value) => (value as String),
  );

  /// Filter by name
  late final ComparableFilterField<String> name = ComparableFilterField<String>(
    field: path.append('name'),
    toJson: (value) => (value as String),
  );

  /// Filter by createdAt
  late final ComparableFilterField<DateTime> createdAt =
      ComparableFilterField<DateTime>(
        field: path.append('createdAt'),
        toJson: (value) => const DateTimeConverter().toJson(value),
      );

  /// Filter by updatedAt
  late final ComparableFilterField<DateTime> updatedAt =
      ComparableFilterField<DateTime>(
        field: path.append('updatedAt'),
        toJson: (value) => const DateTimeConverter().toJson(value),
      );

  /// Filter by docId
  late final ComparableFilterField<String> docId =
      ComparableFilterField<String>(
        field: FieldPath.documentId,
        toJson: (value) => (value as String),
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
    field: path.append('id'),
    context: $context,
  );

  /// Access nested name for ordering
  late final OrderByField<String> name = OrderByField<String>(
    field: path.append('name'),
    context: $context,
  );

  /// Access nested createdAt for ordering
  late final OrderByField<DateTime> createdAt = OrderByField<DateTime>(
    field: path.append('createdAt'),
    context: $context,
  );

  /// Access nested updatedAt for ordering
  late final OrderByField<DateTime> updatedAt = OrderByField<DateTime>(
    field: path.append('updatedAt'),
    context: $context,
  );

  /// Access nested docId for ordering
  late final OrderByField<String> docId = OrderByField<String>(
    field: FieldPath.documentId,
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
