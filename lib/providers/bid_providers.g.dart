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
    required (String, String) super.argument,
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
    final argument = this.argument as (String, String);
    return bidById(ref, argument.$1, argument.$2);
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

String _$bidByIdHash() => r'9f7799b53e6327ac09cc1f63bfca56b5c766a2f3';

final class BidByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Bid?>, (String, String)> {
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

  BidByIdProvider call(String id, String requestId) =>
      BidByIdProvider._(argument: (id, requestId), from: this);

  @override
  String toString() => r'bidByIdProvider';
}

@ProviderFor(bidForMaterialsRequest)
const bidForMaterialsRequestProvider = BidForMaterialsRequestFamily._();

final class BidForMaterialsRequestProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bid>?>,
          List<Bid>?,
          Stream<List<Bid>?>
        >
    with $FutureModifier<List<Bid>?>, $StreamProvider<List<Bid>?> {
  const BidForMaterialsRequestProvider._({
    required BidForMaterialsRequestFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'bidForMaterialsRequestProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = bidRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$bidForMaterialsRequestHash();

  @override
  String toString() {
    return r'bidForMaterialsRequestProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Bid>?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Bid>?> create(Ref ref) {
    final argument = this.argument as String;
    return bidForMaterialsRequest(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BidForMaterialsRequestProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bidForMaterialsRequestHash() =>
    r'1fcb9be0f9ce3b95d526960cc7ea25ea3cd71503';

final class BidForMaterialsRequestFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Bid>?>, String> {
  const BidForMaterialsRequestFamily._()
    : super(
        retry: null,
        name: r'bidForMaterialsRequestProvider',
        dependencies: const <ProviderOrFamily>[bidRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          BidForMaterialsRequestProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  BidForMaterialsRequestProvider call(String requestId) =>
      BidForMaterialsRequestProvider._(argument: requestId, from: this);

  @override
  String toString() => r'bidForMaterialsRequestProvider';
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

String _$bidControllerHash() => r'e04601ed51eca3fdbdd16cc568c25b4523e5d435';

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
