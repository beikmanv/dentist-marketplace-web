// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bid_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(bidRepository)
const bidRepositoryProvider = BidRepositoryProvider._();

final class BidRepositoryProvider
    extends $FunctionalProvider<BidRepository, BidRepository, BidRepository>
    with $Provider<BidRepository> {
  const BidRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bidRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bidRepositoryHash();

  @$internal
  @override
  $ProviderElement<BidRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BidRepository create(Ref ref) {
    return bidRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BidRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BidRepository>(value),
    );
  }
}

String _$bidRepositoryHash() => r'55af460f9675734a5390d0b4afce5821091c1102';

@ProviderFor(bidById)
const bidByIdProvider = BidByIdFamily._();

final class BidByIdProvider
    extends $FunctionalProvider<AsyncValue<Bid?>, Bid?, Stream<Bid?>>
    with $FutureModifier<Bid?>, $StreamProvider<Bid?> {
  const BidByIdProvider._({
    required BidByIdFamily super.from,
    required (String, String, RequestKind) super.argument,
  }) : super(
         retry: null,
         name: r'bidByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = bidRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$bidByIdHash();

  @override
  String toString() {
    return r'bidByIdProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<Bid?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Bid?> create(Ref ref) {
    final argument = this.argument as (String, String, RequestKind);
    return bidById(ref, argument.$1, argument.$2, argument.$3);
  }

  @override
  bool operator ==(Object other) {
    return other is BidByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bidByIdHash() => r'6674da52bc4829b233fab906736b7874474d4a86';

final class BidByIdFamily extends $Family
    with
        $FunctionalFamilyOverride<Stream<Bid?>, (String, String, RequestKind)> {
  const BidByIdFamily._()
    : super(
        retry: null,
        name: r'bidByIdProvider',
        dependencies: const <ProviderOrFamily>[bidRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          BidByIdProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  BidByIdProvider call(String id, String requestId, RequestKind requestKind) =>
      BidByIdProvider._(argument: (id, requestId, requestKind), from: this);

  @override
  String toString() => r'bidByIdProvider';
}

@ProviderFor(bidForRequest)
const bidForRequestProvider = BidForRequestFamily._();

final class BidForRequestProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bid>?>,
          List<Bid>?,
          Stream<List<Bid>?>
        >
    with $FutureModifier<List<Bid>?>, $StreamProvider<List<Bid>?> {
  const BidForRequestProvider._({
    required BidForRequestFamily super.from,
    required (String, RequestKind) super.argument,
  }) : super(
         retry: null,
         name: r'bidForRequestProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = bidRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$bidForRequestHash();

  @override
  String toString() {
    return r'bidForRequestProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<Bid>?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Bid>?> create(Ref ref) {
    final argument = this.argument as (String, RequestKind);
    return bidForRequest(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is BidForRequestProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bidForRequestHash() => r'7c3389d638bdabdaf6d20bd27d7663cb5ea87f53';

final class BidForRequestFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Bid>?>, (String, RequestKind)> {
  const BidForRequestFamily._()
    : super(
        retry: null,
        name: r'bidForRequestProvider',
        dependencies: const <ProviderOrFamily>[bidRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          BidForRequestProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  BidForRequestProvider call(String requestId, RequestKind requestKind) =>
      BidForRequestProvider._(argument: (requestId, requestKind), from: this);

  @override
  String toString() => r'bidForRequestProvider';
}

@ProviderFor(BidController)
const bidControllerProvider = BidControllerProvider._();

final class BidControllerProvider
    extends $NotifierProvider<BidController, void> {
  const BidControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bidControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bidControllerHash();

  @$internal
  @override
  BidController create() => BidController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$bidControllerHash() => r'778738dbcf5d30208232f0033290c057c4fab107';

abstract class _$BidController extends $Notifier<void> {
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
