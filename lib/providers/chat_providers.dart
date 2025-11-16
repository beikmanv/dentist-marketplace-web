import 'package:dental_marketplace_models/models/message.dart';
import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/repositories/message_repository.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_providers.g.dart';

@riverpod
MessageRepository messageRepository(Ref ref) =>
    MessageRepository();

@Riverpod(dependencies: [messageRepository])
Stream<Message?> messageById(Ref ref, String id) {
  final repo = ref.watch(messageRepositoryProvider);
  return repo.streamMessageById(id);
}

@Riverpod(dependencies: [messageRepository])
Stream<List<Message>?> messageForMaterialsRequest(Ref ref, String requestId) {
  final repo = ref.watch(messageRepositoryProvider);
  return repo.streamMessagesForRequest(requestId);
}

@riverpod
class MessageController extends _$MessageController {
  late final MessageRepository _repo;

  @override
  void build() {
    _repo = ref.watch(messageRepositoryProvider);
  }

Future<Message> sendMessage({
    required String senderId,
    required String requestId,
    required String text,
    String? replyToId,
  }) async => await _repo.sendMessage(senderId: senderId, requestId: requestId, text: text, replyToId: replyToId);

  Future<void> deleteMessage(String id) async =>
      await _repo.deleteMessage(id);

  Future<void> updateMessage({
    required String id,
    required MessageStatus status,
    String? requestId
  }) async => await _repo.updateMessage(id: id, status: status);
}
