import 'package:dental_marketplace_models/models/message.dart';
import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/repositories/message_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_providers.g.dart';

@riverpod
MessageRepository messageRepository(Ref ref) => MessageRepository();

@Riverpod(dependencies: [messageRepository])
Stream<List<Message>?> messagesForRequest(
  Ref ref,
  String requestId,
  RequestKind requestKind,
) {
  final repo = ref.watch(messageRepositoryProvider);
  return repo.streamMessagesForRequest(requestId, requestKind);
}

@riverpod
class MessageController extends _$MessageController {
  late final MessageRepository _repo;

  @override
  void build() {
    _repo = ref.watch(messageRepositoryProvider);
  }

  Message createMessage({
    required String senderId,
    required String senderName,
    required String requestId,
    required RequestKind requestKind,
    required String text,
    String? replyToId,
  }) => _repo.createMessage(
    senderId: senderId,
    senderName: senderName,
    requestId: requestId,
    requestKind: requestKind,
    text: text,
    replyToId: replyToId,
  );

  Future<void> sendMessage({
    required Message m,
    required RequestKind requestKind,
  }) async => await _repo.sendMessage(m: m, requestKind: requestKind);

  Future<void> deleteMessage({
    required String id,
    required String requestId,
    required RequestKind requestKind,
  }) async => await _repo.deleteMessage(
    id: id,
    requestId: requestId,
    requestKind: requestKind,
  );

  Future<void> updateMessage({
    required String id,
    required String requestId,
    required RequestKind requestKind,
    required MessageStatus status,
  }) async => await _repo.updateMessage(
    id: id,
    status: status,
    requestId: requestId,
    requestKind: requestKind,
  );
}
