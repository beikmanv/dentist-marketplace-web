import 'package:dental_marketplace_models/models/enums.dart';
import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';
part 'message.g.dart';

@freezed
@firestoreOdm
abstract class Message with _$Message {
  const factory Message({
    @DocumentIdField() required String id,
    required String requestId,
    required String senderId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required MessageStatus status,
    required String text,
    String? replyToId,
  }) = _Message;

  factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);
}