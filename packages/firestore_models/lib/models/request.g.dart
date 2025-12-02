// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LabworkRequest _$LabworkRequestFromJson(Map<String, dynamic> json) =>
    _LabworkRequest(
      id: json['id'] as String,
      senderId: json['senderId'] as String,
      recipientId: json['recipientId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      requiredAt: DateTime.parse(json['requiredAt'] as String),
      status: $enumDecode(_$LabworkStatusEnumMap, json['status']),
      idemKey: json['idemKey'] as String,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$LabworkRequestToJson(_LabworkRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'senderId': instance.senderId,
      'recipientId': instance.recipientId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'requiredAt': instance.requiredAt.toIso8601String(),
      'status': _$LabworkStatusEnumMap[instance.status]!,
      'idemKey': instance.idemKey,
      'note': instance.note,
    };

const _$LabworkStatusEnumMap = {
  LabworkStatus.requested: 'requested',
  LabworkStatus.rejected: 'rejected',
  LabworkStatus.backlog: 'backlog',
  LabworkStatus.pickup: 'pickup',
  LabworkStatus.inDesign: 'in_design',
  LabworkStatus.ready: 'ready',
  LabworkStatus.delivered: 'delivered',
};

_MaterialsRequest _$MaterialsRequestFromJson(Map<String, dynamic> json) =>
    _MaterialsRequest(
      id: json['id'] as String,
      senderId: json['senderId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      requiredAt: DateTime.parse(json['requiredAt'] as String),
      status: $enumDecode(_$MaterialsStatusEnumMap, json['status']),
      idemKey: json['idemKey'] as String,
      materials:
          (json['materials'] as List<dynamic>?)
              ?.map((e) => MaterialOrder.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      catchmentAreaKm: (json['catchmentAreaKm'] as num?)?.toDouble() ?? 20.0,
      destination: locationFromJson(
        json['destination'] as Map<String, dynamic>,
      ),
      recipientId: json['recipientId'] as String?,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$MaterialsRequestToJson(_MaterialsRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'senderId': instance.senderId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'requiredAt': instance.requiredAt.toIso8601String(),
      'status': _$MaterialsStatusEnumMap[instance.status]!,
      'idemKey': instance.idemKey,
      'materials': instance.materials?.map((e) => e.toJson()).toList(),
      'catchmentAreaKm': instance.catchmentAreaKm,
      'destination': locationToJson(instance.destination),
      'recipientId': instance.recipientId,
      'note': instance.note,
    };

const _$MaterialsStatusEnumMap = {
  MaterialsStatus.requested: 'requested',
  MaterialsStatus.accepted: 'accepted',
  MaterialsStatus.inProgress: 'in_progress',
  MaterialsStatus.ready: 'ready',
  MaterialsStatus.delivered: 'delivered',
  MaterialsStatus.completed: 'completed',
  MaterialsStatus.cancelled: 'cancelled',
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

/// Patch builder for `LabworkRequest` model
class LabworkRequestPatchBuilder<$$T extends LabworkRequest?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `LabworkRequest`
  LabworkRequestPatchBuilder({required super.toJson, super.field});

  /// Update id field `String`
  late final PatchBuilder<String, String> id = PatchBuilder(
    field: path.append('id'),
    toJson: (value) => (value as String),
  );

  /// Update senderId field `String`
  late final PatchBuilder<String, String> senderId = PatchBuilder(
    field: path.append('senderId'),
    toJson: (value) => (value as String),
  );

  /// Update recipientId field `String`
  late final PatchBuilder<String, String> recipientId = PatchBuilder(
    field: path.append('recipientId'),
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

  /// Update requiredAt field `DateTime`
  late final DateTimeFieldUpdate<DateTime> requiredAt = DateTimeFieldUpdate(
    field: path.append('requiredAt'),
  );

  /// Update status field `LabworkStatus`
  late final PatchBuilder<LabworkStatus, String> status = PatchBuilder(
    field: path.append('status'),
    toJson: (value) =>
        ({
              LabworkStatus.requested: 'requested',
              LabworkStatus.rejected: 'rejected',
              LabworkStatus.backlog: 'backlog',
              LabworkStatus.pickup: 'pickup',
              LabworkStatus.inDesign: 'in_design',
              LabworkStatus.ready: 'ready',
              LabworkStatus.delivered: 'delivered',
            }[value]
            as String),
  );

  /// Update idemKey field `String`
  late final PatchBuilder<String, String> idemKey = PatchBuilder(
    field: path.append('idemKey'),
    toJson: (value) => (value as String),
  );

  /// Update note field `String?`
  late final PatchBuilder<String?, String?> note = PatchBuilder(
    field: path.append('note'),
    toJson: (value) => (value as String?),
  );
}

/// Generated FilterBuilder for `LabworkRequest`
class LabworkRequestFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `LabworkRequest`
  LabworkRequestFilterBuilder({super.field});

  /// Filter by id
  late final ComparableFilterField<String> id = ComparableFilterField<String>(
    field: FieldPath.documentId,
    toJson: (value) => (value as String),
  );

  /// Filter by senderId
  late final ComparableFilterField<String> senderId =
      ComparableFilterField<String>(
        field: path.append('senderId'),
        toJson: (value) => (value as String),
      );

  /// Filter by recipientId
  late final ComparableFilterField<String> recipientId =
      ComparableFilterField<String>(
        field: path.append('recipientId'),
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

  /// Filter by requiredAt
  late final ComparableFilterField<DateTime> requiredAt =
      ComparableFilterField<DateTime>(
        field: path.append('requiredAt'),
        toJson: (value) => const DateTimeConverter().toJson(value),
      );

  /// Filter by status
  late final ComparableFilterField<LabworkStatus> status =
      ComparableFilterField<LabworkStatus>(
        field: path.append('status'),
        toJson: (value) =>
            ({
                  LabworkStatus.requested: 'requested',
                  LabworkStatus.rejected: 'rejected',
                  LabworkStatus.backlog: 'backlog',
                  LabworkStatus.pickup: 'pickup',
                  LabworkStatus.inDesign: 'in_design',
                  LabworkStatus.ready: 'ready',
                  LabworkStatus.delivered: 'delivered',
                }[value]
                as String),
      );

  /// Filter by idemKey
  late final ComparableFilterField<String> idemKey =
      ComparableFilterField<String>(
        field: path.append('idemKey'),
        toJson: (value) => (value as String),
      );

  /// Filter by note
  late final ComparableFilterField<String?> note =
      ComparableFilterField<String?>(
        field: path.append('note'),
        toJson: (value) => (value as String?),
      );
}

/// Generated RootFilterBuilder for `LabworkRequest`
class LabworkRequestFilterBuilderRoot extends LabworkRequestFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `LabworkRequest`
  LabworkRequestFilterBuilderRoot();
}

/// Generated OrderByBuilder for `LabworkRequest`
class LabworkRequestOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  LabworkRequestOrderByBuilder({required super.context, super.field});

  /// Access nested id for ordering
  late final OrderByField<String> id = OrderByField<String>(
    field: FieldPath.documentId,
    context: $context,
  );

  /// Access nested senderId for ordering
  late final OrderByField<String> senderId = OrderByField<String>(
    field: path.append('senderId'),
    context: $context,
  );

  /// Access nested recipientId for ordering
  late final OrderByField<String> recipientId = OrderByField<String>(
    field: path.append('recipientId'),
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

  /// Access nested requiredAt for ordering
  late final OrderByField<DateTime> requiredAt = OrderByField<DateTime>(
    field: path.append('requiredAt'),
    context: $context,
  );

  /// Access nested status for ordering
  late final OrderByField<LabworkStatus> status = OrderByField<LabworkStatus>(
    field: path.append('status'),
    context: $context,
    defaultValue: LabworkStatus.requested,
  );

  /// Access nested idemKey for ordering
  late final OrderByField<String> idemKey = OrderByField<String>(
    field: path.append('idemKey'),
    context: $context,
  );

  /// Access nested note for ordering
  late final OrderByField<String?> note = OrderByField<String?>(
    field: path.append('note'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `LabworkRequest`
class LabworkRequestAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  LabworkRequestAggregateFieldSelector({required super.context, super.field});
}

/// Generated AggregateFieldSelector for `LabworkRequest`
class LabworkRequestAggregateBuilderRoot
    extends LabworkRequestAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  LabworkRequestAggregateBuilderRoot({required super.context, super.field});
}

/// Patch builder for `MaterialsRequest` model
class MaterialsRequestPatchBuilder<$$T extends MaterialsRequest?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `MaterialsRequest`
  MaterialsRequestPatchBuilder({required super.toJson, super.field});

  /// Update id field `String`
  late final PatchBuilder<String, String> id = PatchBuilder(
    field: path.append('id'),
    toJson: (value) => (value as String),
  );

  /// Update senderId field `String`
  late final PatchBuilder<String, String> senderId = PatchBuilder(
    field: path.append('senderId'),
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

  /// Update requiredAt field `DateTime`
  late final DateTimeFieldUpdate<DateTime> requiredAt = DateTimeFieldUpdate(
    field: path.append('requiredAt'),
  );

  /// Update status field `MaterialsStatus`
  late final PatchBuilder<MaterialsStatus, String> status = PatchBuilder(
    field: path.append('status'),
    toJson: (value) =>
        ({
              MaterialsStatus.requested: 'requested',
              MaterialsStatus.accepted: 'accepted',
              MaterialsStatus.inProgress: 'in_progress',
              MaterialsStatus.ready: 'ready',
              MaterialsStatus.delivered: 'delivered',
              MaterialsStatus.completed: 'completed',
              MaterialsStatus.cancelled: 'cancelled',
            }[value]
            as String),
  );

  /// Update idemKey field `String`
  late final PatchBuilder<String, String> idemKey = PatchBuilder(
    field: path.append('idemKey'),
    toJson: (value) => (value as String),
  );

  /// Update materials field `List<MaterialOrder>?`
  late final ListFieldUpdate<
    List<MaterialOrder>?,
    MaterialOrder,
    Map<String, dynamic>
  >
  materials = ListFieldUpdate(
    field: path.append('materials'),
    elementToJson: (value) => (value.toJson() as Map<String, dynamic>),
  );

  /// Update catchmentAreaKm field `double`
  late final NumericFieldUpdate<double> catchmentAreaKm = NumericFieldUpdate(
    field: path.append('catchmentAreaKm'),
  );

  /// Update destination field `Location?`
  late final LocationPatchBuilder<Location?> destination = LocationPatchBuilder(
    field: path.append('destination'),
    toJson: (value) =>
        (value == null ? null : value!.toJson() as Map<String, dynamic>?),
  );

  /// Update recipientId field `String?`
  late final PatchBuilder<String?, String?> recipientId = PatchBuilder(
    field: path.append('recipientId'),
    toJson: (value) => (value as String?),
  );

  /// Update note field `String?`
  late final PatchBuilder<String?, String?> note = PatchBuilder(
    field: path.append('note'),
    toJson: (value) => (value as String?),
  );
}

/// Generated FilterBuilder for `MaterialsRequest`
class MaterialsRequestFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `MaterialsRequest`
  MaterialsRequestFilterBuilder({super.field});

  /// Filter by id
  late final ComparableFilterField<String> id = ComparableFilterField<String>(
    field: FieldPath.documentId,
    toJson: (value) => (value as String),
  );

  /// Filter by senderId
  late final ComparableFilterField<String> senderId =
      ComparableFilterField<String>(
        field: path.append('senderId'),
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

  /// Filter by requiredAt
  late final ComparableFilterField<DateTime> requiredAt =
      ComparableFilterField<DateTime>(
        field: path.append('requiredAt'),
        toJson: (value) => const DateTimeConverter().toJson(value),
      );

  /// Filter by status
  late final ComparableFilterField<MaterialsStatus> status =
      ComparableFilterField<MaterialsStatus>(
        field: path.append('status'),
        toJson: (value) =>
            ({
                  MaterialsStatus.requested: 'requested',
                  MaterialsStatus.accepted: 'accepted',
                  MaterialsStatus.inProgress: 'in_progress',
                  MaterialsStatus.ready: 'ready',
                  MaterialsStatus.delivered: 'delivered',
                  MaterialsStatus.completed: 'completed',
                  MaterialsStatus.cancelled: 'cancelled',
                }[value]
                as String),
      );

  /// Filter by idemKey
  late final ComparableFilterField<String> idemKey =
      ComparableFilterField<String>(
        field: path.append('idemKey'),
        toJson: (value) => (value as String),
      );

  /// Filter by materials
  late final ArrayFilterField<
    List<MaterialOrder>?,
    MaterialOrder,
    Map<String, dynamic>
  >
  materials =
      ArrayFilterField<
        List<MaterialOrder>?,
        MaterialOrder,
        Map<String, dynamic>
      >(
        field: path.append('materials'),
        toJson: (value) => value == null
            ? null
            : listToJson(
                value!,
                (value) => (value.toJson() as Map<String, dynamic>),
              ),
        elementToJson: (value) => (value.toJson() as Map<String, dynamic>),
      );

  /// Filter by catchmentAreaKm
  late final ComparableFilterField<double> catchmentAreaKm =
      ComparableFilterField<double>(
        field: path.append('catchmentAreaKm'),
        toJson: (value) => (value as double),
      );

  /// Filter by destination
  late final LocationFilterBuilder destination = LocationFilterBuilder(
    field: path.append('destination'),
  );

  /// Filter by recipientId
  late final ComparableFilterField<String?> recipientId =
      ComparableFilterField<String?>(
        field: path.append('recipientId'),
        toJson: (value) => (value as String?),
      );

  /// Filter by note
  late final ComparableFilterField<String?> note =
      ComparableFilterField<String?>(
        field: path.append('note'),
        toJson: (value) => (value as String?),
      );
}

/// Generated RootFilterBuilder for `MaterialsRequest`
class MaterialsRequestFilterBuilderRoot extends MaterialsRequestFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `MaterialsRequest`
  MaterialsRequestFilterBuilderRoot();
}

/// Generated OrderByBuilder for `MaterialsRequest`
class MaterialsRequestOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  MaterialsRequestOrderByBuilder({required super.context, super.field});

  /// Access nested id for ordering
  late final OrderByField<String> id = OrderByField<String>(
    field: FieldPath.documentId,
    context: $context,
  );

  /// Access nested senderId for ordering
  late final OrderByField<String> senderId = OrderByField<String>(
    field: path.append('senderId'),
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

  /// Access nested requiredAt for ordering
  late final OrderByField<DateTime> requiredAt = OrderByField<DateTime>(
    field: path.append('requiredAt'),
    context: $context,
  );

  /// Access nested status for ordering
  late final OrderByField<MaterialsStatus> status =
      OrderByField<MaterialsStatus>(
        field: path.append('status'),
        context: $context,
        defaultValue: MaterialsStatus.requested,
      );

  /// Access nested idemKey for ordering
  late final OrderByField<String> idemKey = OrderByField<String>(
    field: path.append('idemKey'),
    context: $context,
  );

  /// Access nested materials for ordering
  late final OrderByField<List<MaterialOrder>?> materials =
      OrderByField<List<MaterialOrder>?>(
        field: path.append('materials'),
        context: $context,
      );

  /// Access nested catchmentAreaKm for ordering
  late final OrderByField<double> catchmentAreaKm = OrderByField<double>(
    field: path.append('catchmentAreaKm'),
    context: $context,
  );

  /// Access nested destination for ordering
  late final LocationOrderByBuilder destination = LocationOrderByBuilder(
    field: path.append('destination'),
    context: $context,
  );

  /// Access nested recipientId for ordering
  late final OrderByField<String?> recipientId = OrderByField<String?>(
    field: path.append('recipientId'),
    context: $context,
  );

  /// Access nested note for ordering
  late final OrderByField<String?> note = OrderByField<String?>(
    field: path.append('note'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `MaterialsRequest`
class MaterialsRequestAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  MaterialsRequestAggregateFieldSelector({required super.context, super.field});

  /// catchmentAreaKm field for aggregation
  late final AggregateField<double> catchmentAreaKm = AggregateField<double>(
    field: path.append('catchmentAreaKm'),
    context: $context,
  );

  /// destination field for aggregation
  late final LocationAggregateFieldSelector destination =
      LocationAggregateFieldSelector(
        field: path.append('destination'),
        context: $context,
      );
}

/// Generated AggregateFieldSelector for `MaterialsRequest`
class MaterialsRequestAggregateBuilderRoot
    extends MaterialsRequestAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  MaterialsRequestAggregateBuilderRoot({required super.context, super.field});
}
