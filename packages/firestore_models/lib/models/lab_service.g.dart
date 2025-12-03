// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lab_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LabService _$LabServiceFromJson(Map<String, dynamic> json) => _LabService(
  id: json['id'] as String,
  name: json['name'] as String,
  subunitPrice: (json['subunitPrice'] as num).toInt(),
  currency: json['currency'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$LabServiceToJson(_LabService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'subunitPrice': instance.subunitPrice,
      'currency': instance.currency,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

/// Patch builder for `LabService` model
class LabServicePatchBuilder<$$T extends LabService?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `LabService`
  LabServicePatchBuilder({required super.toJson, super.field});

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

  /// Update subunitPrice field `int`
  late final NumericFieldUpdate<int> subunitPrice = NumericFieldUpdate(
    field: path.append('subunitPrice'),
  );

  /// Update currency field `String`
  late final PatchBuilder<String, String> currency = PatchBuilder(
    field: path.append('currency'),
    toJson: (value) => (value as String),
  );

  /// Update createdAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> createdAt = DateTimeFieldUpdate(
    field: path.append('createdAt'),
  );

  /// Update updatedAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> updatedAt = DateTimeFieldUpdate(
    field: path.append('updatedAt'),
  );
}

/// Generated FilterBuilder for `LabService`
class LabServiceFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `LabService`
  LabServiceFilterBuilder({super.field});

  /// Filter by id
  late final ComparableFilterField<String> id = ComparableFilterField<String>(
    field: FieldPath.documentId,
    toJson: (value) => (value as String),
  );

  /// Filter by name
  late final ComparableFilterField<String> name = ComparableFilterField<String>(
    field: path.append('name'),
    toJson: (value) => (value as String),
  );

  /// Filter by subunitPrice
  late final ComparableFilterField<int> subunitPrice =
      ComparableFilterField<int>(
        field: path.append('subunitPrice'),
        toJson: (value) => (value as int),
      );

  /// Filter by currency
  late final ComparableFilterField<String> currency =
      ComparableFilterField<String>(
        field: path.append('currency'),
        toJson: (value) => (value as String),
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
}

/// Generated RootFilterBuilder for `LabService`
class LabServiceFilterBuilderRoot extends LabServiceFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `LabService`
  LabServiceFilterBuilderRoot();
}

/// Generated OrderByBuilder for `LabService`
class LabServiceOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  LabServiceOrderByBuilder({required super.context, super.field});

  /// Access nested id for ordering
  late final OrderByField<String> id = OrderByField<String>(
    field: FieldPath.documentId,
    context: $context,
  );

  /// Access nested name for ordering
  late final OrderByField<String> name = OrderByField<String>(
    field: path.append('name'),
    context: $context,
  );

  /// Access nested subunitPrice for ordering
  late final OrderByField<int> subunitPrice = OrderByField<int>(
    field: path.append('subunitPrice'),
    context: $context,
  );

  /// Access nested currency for ordering
  late final OrderByField<String> currency = OrderByField<String>(
    field: path.append('currency'),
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
}

/// Generated AggregateFieldSelector for `LabService`
class LabServiceAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  LabServiceAggregateFieldSelector({required super.context, super.field});

  /// subunitPrice field for aggregation
  late final AggregateField<int> subunitPrice = AggregateField<int>(
    field: path.append('subunitPrice'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `LabService`
class LabServiceAggregateBuilderRoot extends LabServiceAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  LabServiceAggregateBuilderRoot({required super.context, super.field});
}
