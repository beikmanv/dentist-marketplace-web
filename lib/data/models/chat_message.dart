import 'package:json_annotation/json_annotation.dart';

part 'chat_message.g.dart';

@JsonSerializable(explicitToJson: true)
class ChatMessage {
  final String id;
  final String requestId;
  final String userId;
  final String text;
  final DateTime sentAt;

  const ChatMessage({
    required this.id,
    required this.requestId,
    required this.userId,
    required this.text,
    required this.sentAt,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);

  Map<String, dynamic> toJson() => _$ChatMessageToJson(this);
}
