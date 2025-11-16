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

@ProviderFor(messageById)
const messageByIdProvider = MessageByIdFamily._();

final class MessageByIdProvider
    extends
        $FunctionalProvider<AsyncValue<Message?>, Message?, Stream<Message?>>
    with $FutureModifier<Message?>, $StreamProvider<Message?> {
  const MessageByIdProvider._({
    required MessageByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'messageByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = messageRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$messageByIdHash();

  @override
  String toString() {
    return r'messageByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Message?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Message?> create(Ref ref) {
    final argument = this.argument as String;
    return messageById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MessageByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$messageByIdHash() => r'4ecbba17c08d30f5ac3fc6e0d88eab310f2acd89';

final class MessageByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Message?>, String> {
  const MessageByIdFamily._()
    : super(
        retry: null,
        name: r'messageByIdProvider',
        dependencies: const <ProviderOrFamily>[messageRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          MessageByIdProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  MessageByIdProvider call(String id) =>
      MessageByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'messageByIdProvider';
}

@ProviderFor(messageForMaterialsRequest)
const messageForMaterialsRequestProvider = MessageForMaterialsRequestFamily._();

final class MessageForMaterialsRequestProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Message>?>,
          List<Message>?,
          Stream<List<Message>?>
        >
    with $FutureModifier<List<Message>?>, $StreamProvider<List<Message>?> {
  const MessageForMaterialsRequestProvider._({
    required MessageForMaterialsRequestFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'messageForMaterialsRequestProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = messageRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$messageForMaterialsRequestHash();

  @override
  String toString() {
    return r'messageForMaterialsRequestProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Message>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Message>?> create(Ref ref) {
    final argument = this.argument as String;
    return messageForMaterialsRequest(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MessageForMaterialsRequestProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$messageForMaterialsRequestHash() =>
    r'a14f3d5e99f38b214dad5e8cd1420c30ec8ae135';

final class MessageForMaterialsRequestFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Message>?>, String> {
  const MessageForMaterialsRequestFamily._()
    : super(
        retry: null,
        name: r'messageForMaterialsRequestProvider',
        dependencies: const <ProviderOrFamily>[messageRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          MessageForMaterialsRequestProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  MessageForMaterialsRequestProvider call(String requestId) =>
      MessageForMaterialsRequestProvider._(argument: requestId, from: this);

  @override
  String toString() => r'messageForMaterialsRequestProvider';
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

String _$messageControllerHash() => r'1d7334f66ec561741d478b610280bd3acc564691';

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
