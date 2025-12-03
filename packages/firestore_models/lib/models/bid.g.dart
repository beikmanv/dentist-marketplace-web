// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bid.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Bid _$BidFromJson(Map<String, dynamic> json) => _Bid(
  id: json['id'] as String,
  requestId: json['requestId'] as String,
  senderId: json['senderId'] as String,
  subunitPrice: (json['subunitPrice'] as num).toInt(),
  currency: json['currency'] as String,
  deadline: Duration(microseconds: (json['deadline'] as num).toInt()),
  idemKey: json['idemKey'] as String,
  status: $enumDecode(_$BidStatusEnumMap, json['status']),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  note: json['note'] as String?,
);

Map<String, dynamic> _$BidToJson(_Bid instance) => <String, dynamic>{
  'id': instance.id,
  'requestId': instance.requestId,
  'senderId': instance.senderId,
  'subunitPrice': instance.subunitPrice,
  'currency': instance.currency,
  'deadline': instance.deadline.inMicroseconds,
  'idemKey': instance.idemKey,
  'status': _$BidStatusEnumMap[instance.status]!,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'note': instance.note,
};

const _$BidStatusEnumMap = {
  BidStatus.pending: 'pending',
  BidStatus.accepted: 'accepted',
  BidStatus.rejected: 'rejected',
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

/// Patch builder for `Bid` model
class BidPatchBuilder<$$T extends Bid?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `Bid`
  BidPatchBuilder({required super.toJson, super.field});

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

  /// Update senderId field `String`
  late final PatchBuilder<String, String> senderId = PatchBuilder(
    field: path.append('senderId'),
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

  /// Update deadline field `Duration`
  late final DurationFieldUpdate<Duration> deadline = DurationFieldUpdate(
    field: path.append('deadline'),
  );

  /// Update idemKey field `String`
  late final PatchBuilder<String, String> idemKey = PatchBuilder(
    field: path.append('idemKey'),
    toJson: (value) => (value as String),
  );

  /// Update status field `BidStatus`
  late final PatchBuilder<BidStatus, String> status = PatchBuilder(
    field: path.append('status'),
    toJson: (value) =>
        ({
              BidStatus.pending: 'pending',
              BidStatus.accepted: 'accepted',
              BidStatus.rejected: 'rejected',
            }[value]
            as String),
  );

  /// Update createdAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> createdAt = DateTimeFieldUpdate(
    field: path.append('createdAt'),
  );

  /// Update updatedAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> updatedAt = DateTimeFieldUpdate(
    field: path.append('updatedAt'),
  );

  /// Update note field `String?`
  late final PatchBuilder<String?, String?> note = PatchBuilder(
    field: path.append('note'),
    toJson: (value) => (value as String?),
  );
}

/// Generated FilterBuilder for `Bid`
class BidFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `Bid`
  BidFilterBuilder({super.field});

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

  /// Filter by senderId
  late final ComparableFilterField<String> senderId =
      ComparableFilterField<String>(
        field: path.append('senderId'),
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

  /// Filter by deadline
  late final ComparableFilterField<Duration> deadline =
      ComparableFilterField<Duration>(
        field: path.append('deadline'),
        toJson: (value) => const DurationConverter().toJson(value),
      );

  /// Filter by idemKey
  late final ComparableFilterField<String> idemKey =
      ComparableFilterField<String>(
        field: path.append('idemKey'),
        toJson: (value) => (value as String),
      );

  /// Filter by status
  late final ComparableFilterField<BidStatus> status =
      ComparableFilterField<BidStatus>(
        field: path.append('status'),
        toJson: (value) =>
            ({
                  BidStatus.pending: 'pending',
                  BidStatus.accepted: 'accepted',
                  BidStatus.rejected: 'rejected',
                }[value]
                as String),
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

  /// Filter by note
  late final ComparableFilterField<String?> note =
      ComparableFilterField<String?>(
        field: path.append('note'),
        toJson: (value) => (value as String?),
      );
}

/// Generated RootFilterBuilder for `Bid`
class BidFilterBuilderRoot extends BidFilterBuilder with FilterBuilderRoot {
  /// Creates a root filter selector for `Bid`
  BidFilterBuilderRoot();
}

/// Generated OrderByBuilder for `Bid`
class BidOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  BidOrderByBuilder({required super.context, super.field});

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

  /// Access nested senderId for ordering
  late final OrderByField<String> senderId = OrderByField<String>(
    field: path.append('senderId'),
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

  /// Access nested deadline for ordering
  late final OrderByField<Duration> deadline = OrderByField<Duration>(
    field: path.append('deadline'),
    context: $context,
  );

  /// Access nested idemKey for ordering
  late final OrderByField<String> idemKey = OrderByField<String>(
    field: path.append('idemKey'),
    context: $context,
  );

  /// Access nested status for ordering
  late final OrderByField<BidStatus> status = OrderByField<BidStatus>(
    field: path.append('status'),
    context: $context,
    defaultValue: BidStatus.pending,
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

  /// Access nested note for ordering
  late final OrderByField<String?> note = OrderByField<String?>(
    field: path.append('note'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Bid`
class BidAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  BidAggregateFieldSelector({required super.context, super.field});

  /// subunitPrice field for aggregation
  late final AggregateField<int> subunitPrice = AggregateField<int>(
    field: path.append('subunitPrice'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Bid`
class BidAggregateBuilderRoot extends BidAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  BidAggregateBuilderRoot({required super.context, super.field});
}
