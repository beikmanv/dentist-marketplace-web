// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_case.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PortfolioCase _$PortfolioCaseFromJson(Map<String, dynamic> json) =>
    _PortfolioCase(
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

Map<String, dynamic> _$PortfolioCaseToJson(_PortfolioCase instance) =>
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

/// Patch builder for `PortfolioCase` model
class PortfolioCasePatchBuilder<$$T extends PortfolioCase?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `PortfolioCase`
  PortfolioCasePatchBuilder({required super.toJson, super.field});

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

/// Generated FilterBuilder for `PortfolioCase`
class PortfolioCaseFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `PortfolioCase`
  PortfolioCaseFilterBuilder({super.field});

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

/// Generated RootFilterBuilder for `PortfolioCase`
class PortfolioCaseFilterBuilderRoot extends PortfolioCaseFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `PortfolioCase`
  PortfolioCaseFilterBuilderRoot();
}

/// Generated OrderByBuilder for `PortfolioCase`
class PortfolioCaseOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  PortfolioCaseOrderByBuilder({required super.context, super.field});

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

/// Generated AggregateFieldSelector for `PortfolioCase`
class PortfolioCaseAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  PortfolioCaseAggregateFieldSelector({required super.context, super.field});

  /// subunitPrice field for aggregation
  late final AggregateField<int> subunitPrice = AggregateField<int>(
    field: path.append('subunitPrice'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `PortfolioCase`
class PortfolioCaseAggregateBuilderRoot
    extends PortfolioCaseAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  PortfolioCaseAggregateBuilderRoot({required super.context, super.field});
}
