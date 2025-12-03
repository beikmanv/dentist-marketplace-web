// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Message _$MessageFromJson(Map<String, dynamic> json) => _Message(
  id: json['id'] as String,
  requestId: json['requestId'] as String,
  senderId: json['senderId'] as String,
  senderName: json['senderName'] as String,
  status: $enumDecode(_$MessageStatusEnumMap, json['status']),
  text: json['text'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  receivedAt: json['receivedAt'] == null
      ? null
      : DateTime.parse(json['receivedAt'] as String),
  readAt: json['readAt'] == null
      ? null
      : DateTime.parse(json['readAt'] as String),
  replyToId: json['replyToId'] as String?,
);

Map<String, dynamic> _$MessageToJson(_Message instance) => <String, dynamic>{
  'id': instance.id,
  'requestId': instance.requestId,
  'senderId': instance.senderId,
  'senderName': instance.senderName,
  'status': _$MessageStatusEnumMap[instance.status]!,
  'text': instance.text,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'receivedAt': instance.receivedAt?.toIso8601String(),
  'readAt': instance.readAt?.toIso8601String(),
  'replyToId': instance.replyToId,
};

const _$MessageStatusEnumMap = {
  MessageStatus.sent: 'sent',
  MessageStatus.received: 'received',
  MessageStatus.read: 'read',
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

/// Patch builder for `Message` model
class MessagePatchBuilder<$$T extends Message?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `Message`
  MessagePatchBuilder({required super.toJson, super.field});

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

  /// Update senderName field `String`
  late final PatchBuilder<String, String> senderName = PatchBuilder(
    field: path.append('senderName'),
    toJson: (value) => (value as String),
  );

  /// Update status field `MessageStatus`
  late final PatchBuilder<MessageStatus, String> status = PatchBuilder(
    field: path.append('status'),
    toJson: (value) =>
        ({
              MessageStatus.sent: 'sent',
              MessageStatus.received: 'received',
              MessageStatus.read: 'read',
            }[value]
            as String),
  );

  /// Update text field `String`
  late final PatchBuilder<String, String> text = PatchBuilder(
    field: path.append('text'),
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

  /// Update receivedAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> receivedAt = DateTimeFieldUpdate(
    field: path.append('receivedAt'),
  );

  /// Update readAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> readAt = DateTimeFieldUpdate(
    field: path.append('readAt'),
  );

  /// Update replyToId field `String?`
  late final PatchBuilder<String?, String?> replyToId = PatchBuilder(
    field: path.append('replyToId'),
    toJson: (value) => (value as String?),
  );
}

/// Generated FilterBuilder for `Message`
class MessageFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `Message`
  MessageFilterBuilder({super.field});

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

  /// Filter by senderName
  late final ComparableFilterField<String> senderName =
      ComparableFilterField<String>(
        field: path.append('senderName'),
        toJson: (value) => (value as String),
      );

  /// Filter by status
  late final ComparableFilterField<MessageStatus> status =
      ComparableFilterField<MessageStatus>(
        field: path.append('status'),
        toJson: (value) =>
            ({
                  MessageStatus.sent: 'sent',
                  MessageStatus.received: 'received',
                  MessageStatus.read: 'read',
                }[value]
                as String),
      );

  /// Filter by text
  late final ComparableFilterField<String> text = ComparableFilterField<String>(
    field: path.append('text'),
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

  /// Filter by receivedAt
  late final ComparableFilterField<DateTime?> receivedAt =
      ComparableFilterField<DateTime?>(
        field: path.append('receivedAt'),
        toJson: (value) =>
            value == null ? null : const DateTimeConverter().toJson(value!),
      );

  /// Filter by readAt
  late final ComparableFilterField<DateTime?> readAt =
      ComparableFilterField<DateTime?>(
        field: path.append('readAt'),
        toJson: (value) =>
            value == null ? null : const DateTimeConverter().toJson(value!),
      );

  /// Filter by replyToId
  late final ComparableFilterField<String?> replyToId =
      ComparableFilterField<String?>(
        field: path.append('replyToId'),
        toJson: (value) => (value as String?),
      );
}

/// Generated RootFilterBuilder for `Message`
class MessageFilterBuilderRoot extends MessageFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `Message`
  MessageFilterBuilderRoot();
}

/// Generated OrderByBuilder for `Message`
class MessageOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  MessageOrderByBuilder({required super.context, super.field});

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

  /// Access nested senderName for ordering
  late final OrderByField<String> senderName = OrderByField<String>(
    field: path.append('senderName'),
    context: $context,
  );

  /// Access nested status for ordering
  late final OrderByField<MessageStatus> status = OrderByField<MessageStatus>(
    field: path.append('status'),
    context: $context,
    defaultValue: MessageStatus.sent,
  );

  /// Access nested text for ordering
  late final OrderByField<String> text = OrderByField<String>(
    field: path.append('text'),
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

  /// Access nested receivedAt for ordering
  late final OrderByField<DateTime?> receivedAt = OrderByField<DateTime?>(
    field: path.append('receivedAt'),
    context: $context,
  );

  /// Access nested readAt for ordering
  late final OrderByField<DateTime?> readAt = OrderByField<DateTime?>(
    field: path.append('readAt'),
    context: $context,
  );

  /// Access nested replyToId for ordering
  late final OrderByField<String?> replyToId = OrderByField<String?>(
    field: path.append('replyToId'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Message`
class MessageAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  MessageAggregateFieldSelector({required super.context, super.field});
}

/// Generated AggregateFieldSelector for `Message`
class MessageAggregateBuilderRoot extends MessageAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  MessageAggregateBuilderRoot({required super.context, super.field});
}
