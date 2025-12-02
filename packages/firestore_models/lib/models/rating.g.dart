// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Rating _$RatingFromJson(Map<String, dynamic> json) => _Rating(
  id: json['id'] as String,
  requestId: json['requestId'] as String,
  recipientId: json['recipientId'] as String,
  authorId: json['authorId'] as String,
  score: (json['score'] as num).toInt(),
  idemKey: json['idemKey'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  text: json['text'] as String?,
);

Map<String, dynamic> _$RatingToJson(_Rating instance) => <String, dynamic>{
  'id': instance.id,
  'requestId': instance.requestId,
  'recipientId': instance.recipientId,
  'authorId': instance.authorId,
  'score': instance.score,
  'idemKey': instance.idemKey,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'text': instance.text,
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

/// Patch builder for `Rating` model
class RatingPatchBuilder<$$T extends Rating?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `Rating`
  RatingPatchBuilder({required super.toJson, super.field});

  /// Update id field `String`
  late final PatchBuilder<String, String> id = PatchBuilder(
    field: path.append('id'),
    toJson: (value) => (value as String),
  );

  /// Update requestId field `String`
  late final PatchBuilder<String, String> requestId = PatchBuilder(
    field: path.append('requestId'),
    toJson: (value) => (value as String),
  );

  /// Update recipientId field `String`
  late final PatchBuilder<String, String> recipientId = PatchBuilder(
    field: path.append('recipientId'),
    toJson: (value) => (value as String),
  );

  /// Update authorId field `String`
  late final PatchBuilder<String, String> authorId = PatchBuilder(
    field: path.append('authorId'),
    toJson: (value) => (value as String),
  );

  /// Update score field `int`
  late final NumericFieldUpdate<int> score = NumericFieldUpdate(
    field: path.append('score'),
  );

  /// Update idemKey field `String`
  late final PatchBuilder<String, String> idemKey = PatchBuilder(
    field: path.append('idemKey'),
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

  /// Update text field `String?`
  late final PatchBuilder<String?, String?> text = PatchBuilder(
    field: path.append('text'),
    toJson: (value) => (value as String?),
  );
}

/// Generated FilterBuilder for `Rating`
class RatingFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `Rating`
  RatingFilterBuilder({super.field});

  /// Filter by id
  late final ComparableFilterField<String> id = ComparableFilterField<String>(
    field: FieldPath.documentId,
    toJson: (value) => (value as String),
  );

  /// Filter by requestId
  late final ComparableFilterField<String> requestId =
      ComparableFilterField<String>(
        field: path.append('requestId'),
        toJson: (value) => (value as String),
      );

  /// Filter by recipientId
  late final ComparableFilterField<String> recipientId =
      ComparableFilterField<String>(
        field: path.append('recipientId'),
        toJson: (value) => (value as String),
      );

  /// Filter by authorId
  late final ComparableFilterField<String> authorId =
      ComparableFilterField<String>(
        field: path.append('authorId'),
        toJson: (value) => (value as String),
      );

  /// Filter by score
  late final ComparableFilterField<int> score = ComparableFilterField<int>(
    field: path.append('score'),
    toJson: (value) => (value as int),
  );

  /// Filter by idemKey
  late final ComparableFilterField<String> idemKey =
      ComparableFilterField<String>(
        field: path.append('idemKey'),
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

  /// Filter by text
  late final ComparableFilterField<String?> text =
      ComparableFilterField<String?>(
        field: path.append('text'),
        toJson: (value) => (value as String?),
      );
}

/// Generated RootFilterBuilder for `Rating`
class RatingFilterBuilderRoot extends RatingFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `Rating`
  RatingFilterBuilderRoot();
}

/// Generated OrderByBuilder for `Rating`
class RatingOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  RatingOrderByBuilder({required super.context, super.field});

  /// Access nested id for ordering
  late final OrderByField<String> id = OrderByField<String>(
    field: FieldPath.documentId,
    context: $context,
  );

  /// Access nested requestId for ordering
  late final OrderByField<String> requestId = OrderByField<String>(
    field: path.append('requestId'),
    context: $context,
  );

  /// Access nested recipientId for ordering
  late final OrderByField<String> recipientId = OrderByField<String>(
    field: path.append('recipientId'),
    context: $context,
  );

  /// Access nested authorId for ordering
  late final OrderByField<String> authorId = OrderByField<String>(
    field: path.append('authorId'),
    context: $context,
  );

  /// Access nested score for ordering
  late final OrderByField<int> score = OrderByField<int>(
    field: path.append('score'),
    context: $context,
  );

  /// Access nested idemKey for ordering
  late final OrderByField<String> idemKey = OrderByField<String>(
    field: path.append('idemKey'),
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

  /// Access nested text for ordering
  late final OrderByField<String?> text = OrderByField<String?>(
    field: path.append('text'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Rating`
class RatingAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  RatingAggregateFieldSelector({required super.context, super.field});

  /// score field for aggregation
  late final AggregateField<int> score = AggregateField<int>(
    field: path.append('score'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Rating`
class RatingAggregateBuilderRoot extends RatingAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  RatingAggregateBuilderRoot({required super.context, super.field});
}
