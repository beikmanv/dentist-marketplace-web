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
    required String super.argument,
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
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Bid?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Bid?> create(Ref ref) {
    final argument = this.argument as String;
    return bidById(ref, argument);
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

String _$bidByIdHash() => r'06cbe21cff1ea9a60900a54c882903ba7d70819f';

final class BidByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Bid?>, String> {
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

  BidByIdProvider call(String id) =>
      BidByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'bidByIdProvider';
}

@ProviderFor(sentBids)
const sentBidsProvider = SentBidsProvider._();

final class SentBidsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bid>?>,
          List<Bid>?,
          Stream<List<Bid>?>
        >
    with $FutureModifier<List<Bid>?>, $StreamProvider<List<Bid>?> {
  const SentBidsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sentBidsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[
          bidRepositoryProvider,
          currentUserProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>{
          SentBidsProvider.$allTransitiveDependencies0,
          SentBidsProvider.$allTransitiveDependencies1,
          SentBidsProvider.$allTransitiveDependencies2,
          SentBidsProvider.$allTransitiveDependencies3,
        },
      );

  static const $allTransitiveDependencies0 = bidRepositoryProvider;
  static const $allTransitiveDependencies1 = currentUserProvider;
  static const $allTransitiveDependencies2 =
      CurrentUserProvider.$allTransitiveDependencies0;
  static const $allTransitiveDependencies3 =
      CurrentUserProvider.$allTransitiveDependencies1;

  @override
  String debugGetCreateSourceHash() => _$sentBidsHash();

  @$internal
  @override
  $StreamProviderElement<List<Bid>?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Bid>?> create(Ref ref) {
    return sentBids(ref);
  }
}

String _$sentBidsHash() => r'2184d3c35859d3f7df2b22b10dd8b6a9dd519571';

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

String _$bidControllerHash() => r'6a86e47e4091e6488303a02e67b3cbf535f6d7d7';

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
