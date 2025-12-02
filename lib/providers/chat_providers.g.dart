// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(messageRepository)
const messageRepositoryProvider = MessageRepositoryProvider._();

final class MessageRepositoryProvider
    extends
        $FunctionalProvider<
          MessageRepository,
          MessageRepository,
          MessageRepository
        >
    with $Provider<MessageRepository> {
  const MessageRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'messageRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$messageRepositoryHash();

  @$internal
  @override
  $ProviderElement<MessageRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MessageRepository create(Ref ref) {
    return messageRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MessageRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MessageRepository>(value),
    );
  }
}

String _$messageRepositoryHash() => r'05e3c82460a9f219f7b4e2a0fe43eb70cc142466';

@ProviderFor(messagesForRequest)
const messagesForRequestProvider = MessagesForRequestFamily._();

final class MessagesForRequestProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Message>?>,
          List<Message>?,
          Stream<List<Message>?>
        >
    with $FutureModifier<List<Message>?>, $StreamProvider<List<Message>?> {
  const MessagesForRequestProvider._({
    required MessagesForRequestFamily super.from,
    required (String, RequestKind) super.argument,
  }) : super(
         retry: null,
         name: r'messagesForRequestProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = messageRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$messagesForRequestHash();

  @override
  String toString() {
    return r'messagesForRequestProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<Message>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Message>?> create(Ref ref) {
    final argument = this.argument as (String, RequestKind);
    return messagesForRequest(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is MessagesForRequestProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$messagesForRequestHash() =>
    r'6f8317d382156c8337f206b4e5fdfa2e724af338';

final class MessagesForRequestFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<List<Message>?>,
          (String, RequestKind)
        > {
  const MessagesForRequestFamily._()
    : super(
        retry: null,
        name: r'messagesForRequestProvider',
        dependencies: const <ProviderOrFamily>[messageRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          MessagesForRequestProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  MessagesForRequestProvider call(String requestId, RequestKind requestKind) =>
      MessagesForRequestProvider._(
        argument: (requestId, requestKind),
        from: this,
      );

  @override
  String toString() => r'messagesForRequestProvider';
}

@ProviderFor(MessageController)
const messageControllerProvider = MessageControllerProvider._();

final class MessageControllerProvider
    extends $NotifierProvider<MessageController, void> {
  const MessageControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'messageControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$messageControllerHash();

  @$internal
  @override
  MessageController create() => MessageController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$messageControllerHash() => r'39db9be2537f0edc3aead7538e289f8d0f2fb2df';

abstract class _$MessageController extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
