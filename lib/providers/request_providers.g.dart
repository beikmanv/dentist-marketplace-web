// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(labworkRequestRepository)
const labworkRequestRepositoryProvider = LabworkRequestRepositoryProvider._();

final class LabworkRequestRepositoryProvider
    extends
        $FunctionalProvider<
          LabworkRequestRepository,
          LabworkRequestRepository,
          LabworkRequestRepository
        >
    with $Provider<LabworkRequestRepository> {
  const LabworkRequestRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labworkRequestRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labworkRequestRepositoryHash();

  @$internal
  @override
  $ProviderElement<LabworkRequestRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LabworkRequestRepository create(Ref ref) {
    return labworkRequestRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabworkRequestRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LabworkRequestRepository>(value),
    );
  }
}

String _$labworkRequestRepositoryHash() =>
    r'00b38815328bc211b7da704ae13e6c7c62a3a233';

@ProviderFor(labworkRequestById)
const labworkRequestByIdProvider = LabworkRequestByIdFamily._();

final class LabworkRequestByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<LabworkRequest?>,
          LabworkRequest?,
          Stream<LabworkRequest?>
        >
    with $FutureModifier<LabworkRequest?>, $StreamProvider<LabworkRequest?> {
  const LabworkRequestByIdProvider._({
    required LabworkRequestByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'labworkRequestByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = labworkRequestRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$labworkRequestByIdHash();

  @override
  String toString() {
    return r'labworkRequestByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<LabworkRequest?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<LabworkRequest?> create(Ref ref) {
    final argument = this.argument as String;
    return labworkRequestById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LabworkRequestByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$labworkRequestByIdHash() =>
    r'6507b4053c144e5f6968d366a3e3a00ac2e0b4b7';

final class LabworkRequestByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<LabworkRequest?>, String> {
  const LabworkRequestByIdFamily._()
    : super(
        retry: null,
        name: r'labworkRequestByIdProvider',
        dependencies: const <ProviderOrFamily>[
          labworkRequestRepositoryProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          LabworkRequestByIdProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  LabworkRequestByIdProvider call(String id) =>
      LabworkRequestByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'labworkRequestByIdProvider';
}

@ProviderFor(sentLabworkRequests)
const sentLabworkRequestsProvider = SentLabworkRequestsProvider._();

final class SentLabworkRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<LabworkRequest>?>,
          List<LabworkRequest>?,
          Stream<List<LabworkRequest>?>
        >
    with
        $FutureModifier<List<LabworkRequest>?>,
        $StreamProvider<List<LabworkRequest>?> {
  const SentLabworkRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sentLabworkRequestsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[
          labworkRequestRepositoryProvider,
          currentUserProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>{
          SentLabworkRequestsProvider.$allTransitiveDependencies0,
          SentLabworkRequestsProvider.$allTransitiveDependencies1,
          SentLabworkRequestsProvider.$allTransitiveDependencies2,
          SentLabworkRequestsProvider.$allTransitiveDependencies3,
        },
      );

  static const $allTransitiveDependencies0 = labworkRequestRepositoryProvider;
  static const $allTransitiveDependencies1 = currentUserProvider;
  static const $allTransitiveDependencies2 =
      CurrentUserProvider.$allTransitiveDependencies0;
  static const $allTransitiveDependencies3 =
      CurrentUserProvider.$allTransitiveDependencies1;

  @override
  String debugGetCreateSourceHash() => _$sentLabworkRequestsHash();

  @$internal
  @override
  $StreamProviderElement<List<LabworkRequest>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<LabworkRequest>?> create(Ref ref) {
    return sentLabworkRequests(ref);
  }
}

String _$sentLabworkRequestsHash() =>
    r'97cef13e8f9c0f91e9afe6a3bebe01649b892695';

@ProviderFor(receivedLabworkRequests)
const receivedLabworkRequestsProvider = ReceivedLabworkRequestsProvider._();

final class ReceivedLabworkRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<LabworkRequest>?>,
          List<LabworkRequest>?,
          Stream<List<LabworkRequest>?>
        >
    with
        $FutureModifier<List<LabworkRequest>?>,
        $StreamProvider<List<LabworkRequest>?> {
  const ReceivedLabworkRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivedLabworkRequestsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[
          labworkRequestRepositoryProvider,
          currentUserProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>{
          ReceivedLabworkRequestsProvider.$allTransitiveDependencies0,
          ReceivedLabworkRequestsProvider.$allTransitiveDependencies1,
          ReceivedLabworkRequestsProvider.$allTransitiveDependencies2,
          ReceivedLabworkRequestsProvider.$allTransitiveDependencies3,
        },
      );

  static const $allTransitiveDependencies0 = labworkRequestRepositoryProvider;
  static const $allTransitiveDependencies1 = currentUserProvider;
  static const $allTransitiveDependencies2 =
      CurrentUserProvider.$allTransitiveDependencies0;
  static const $allTransitiveDependencies3 =
      CurrentUserProvider.$allTransitiveDependencies1;

  @override
  String debugGetCreateSourceHash() => _$receivedLabworkRequestsHash();

  @$internal
  @override
  $StreamProviderElement<List<LabworkRequest>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<LabworkRequest>?> create(Ref ref) {
    return receivedLabworkRequests(ref);
  }
}

String _$receivedLabworkRequestsHash() =>
    r'c4a762ec7990b788116ce5ce8a145d34e4f89967';

@ProviderFor(selectedLabworkStatuses)
const selectedLabworkStatusesProvider = SelectedLabworkStatusesProvider._();

final class SelectedLabworkStatusesProvider
    extends
        $FunctionalProvider<
          List<LabworkStatus>,
          List<LabworkStatus>,
          List<LabworkStatus>
        >
    with $Provider<List<LabworkStatus>> {
  const SelectedLabworkStatusesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedLabworkStatusesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedLabworkStatusesHash();

  @$internal
  @override
  $ProviderElement<List<LabworkStatus>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<LabworkStatus> create(Ref ref) {
    return selectedLabworkStatuses(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<LabworkStatus> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<LabworkStatus>>(value),
    );
  }
}

String _$selectedLabworkStatusesHash() =>
    r'e63bdbb11736145d906a527492438838e2d2874a';

@ProviderFor(groupedLabworkRequests)
const groupedLabworkRequestsProvider = GroupedLabworkRequestsProvider._();

final class GroupedLabworkRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<LabworkStatus, List<LabworkRequest>>>,
          Map<LabworkStatus, List<LabworkRequest>>,
          Stream<Map<LabworkStatus, List<LabworkRequest>>>
        >
    with
        $FutureModifier<Map<LabworkStatus, List<LabworkRequest>>>,
        $StreamProvider<Map<LabworkStatus, List<LabworkRequest>>> {
  const GroupedLabworkRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'groupedLabworkRequestsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[
          labworkRequestRepositoryProvider,
          currentUserProvider,
          selectedLabworkStatusesProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>{
          GroupedLabworkRequestsProvider.$allTransitiveDependencies0,
          GroupedLabworkRequestsProvider.$allTransitiveDependencies1,
          GroupedLabworkRequestsProvider.$allTransitiveDependencies2,
          GroupedLabworkRequestsProvider.$allTransitiveDependencies3,
          GroupedLabworkRequestsProvider.$allTransitiveDependencies4,
        },
      );

  static const $allTransitiveDependencies0 = labworkRequestRepositoryProvider;
  static const $allTransitiveDependencies1 = currentUserProvider;
  static const $allTransitiveDependencies2 =
      CurrentUserProvider.$allTransitiveDependencies0;
  static const $allTransitiveDependencies3 =
      CurrentUserProvider.$allTransitiveDependencies1;
  static const $allTransitiveDependencies4 = selectedLabworkStatusesProvider;

  @override
  String debugGetCreateSourceHash() => _$groupedLabworkRequestsHash();

  @$internal
  @override
  $StreamProviderElement<Map<LabworkStatus, List<LabworkRequest>>>
  $createElement($ProviderPointer pointer) => $StreamProviderElement(pointer);

  @override
  Stream<Map<LabworkStatus, List<LabworkRequest>>> create(Ref ref) {
    return groupedLabworkRequests(ref);
  }
}

String _$groupedLabworkRequestsHash() =>
    r'82355492906f864824b1dedb722c9fd37881be3d';

@ProviderFor(LabworkRequestController)
const labworkRequestControllerProvider = LabworkRequestControllerProvider._();

final class LabworkRequestControllerProvider
    extends $NotifierProvider<LabworkRequestController, void> {
  const LabworkRequestControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labworkRequestControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labworkRequestControllerHash();

  @$internal
  @override
  LabworkRequestController create() => LabworkRequestController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$labworkRequestControllerHash() =>
    r'1cf491f9f0fcd00596cd4539e15ae9c33999a01f';

abstract class _$LabworkRequestController extends $Notifier<void> {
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

@ProviderFor(materialsRequestRepository)
const materialsRequestRepositoryProvider =
    MaterialsRequestRepositoryProvider._();

final class MaterialsRequestRepositoryProvider
    extends
        $FunctionalProvider<
          MaterialsRequestRepository,
          MaterialsRequestRepository,
          MaterialsRequestRepository
        >
    with $Provider<MaterialsRequestRepository> {
  const MaterialsRequestRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'materialsRequestRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$materialsRequestRepositoryHash();

  @$internal
  @override
  $ProviderElement<MaterialsRequestRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MaterialsRequestRepository create(Ref ref) {
    return materialsRequestRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MaterialsRequestRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MaterialsRequestRepository>(value),
    );
  }
}

String _$materialsRequestRepositoryHash() =>
    r'87cd4b46c84efc1799daa9cac828d296e0d16527';

@ProviderFor(materialsRequestById)
const materialsRequestByIdProvider = MaterialsRequestByIdFamily._();

final class MaterialsRequestByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<MaterialsRequest?>,
          MaterialsRequest?,
          Stream<MaterialsRequest?>
        >
    with
        $FutureModifier<MaterialsRequest?>,
        $StreamProvider<MaterialsRequest?> {
  const MaterialsRequestByIdProvider._({
    required MaterialsRequestByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'materialsRequestByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = materialsRequestRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$materialsRequestByIdHash();

  @override
  String toString() {
    return r'materialsRequestByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<MaterialsRequest?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MaterialsRequest?> create(Ref ref) {
    final argument = this.argument as String;
    return materialsRequestById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MaterialsRequestByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$materialsRequestByIdHash() =>
    r'32103db2d2f4b82122175e0cf50424442b14c237';

final class MaterialsRequestByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<MaterialsRequest?>, String> {
  const MaterialsRequestByIdFamily._()
    : super(
        retry: null,
        name: r'materialsRequestByIdProvider',
        dependencies: const <ProviderOrFamily>[
          materialsRequestRepositoryProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          MaterialsRequestByIdProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  MaterialsRequestByIdProvider call(String id) =>
      MaterialsRequestByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'materialsRequestByIdProvider';
}

@ProviderFor(sentMaterialsRequests)
const sentMaterialsRequestsProvider = SentMaterialsRequestsProvider._();

final class SentMaterialsRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MaterialsRequest>?>,
          List<MaterialsRequest>?,
          Stream<List<MaterialsRequest>?>
        >
    with
        $FutureModifier<List<MaterialsRequest>?>,
        $StreamProvider<List<MaterialsRequest>?> {
  const SentMaterialsRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sentMaterialsRequestsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[
          materialsRequestRepositoryProvider,
          currentUserProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>{
          SentMaterialsRequestsProvider.$allTransitiveDependencies0,
          SentMaterialsRequestsProvider.$allTransitiveDependencies1,
          SentMaterialsRequestsProvider.$allTransitiveDependencies2,
          SentMaterialsRequestsProvider.$allTransitiveDependencies3,
        },
      );

  static const $allTransitiveDependencies0 = materialsRequestRepositoryProvider;
  static const $allTransitiveDependencies1 = currentUserProvider;
  static const $allTransitiveDependencies2 =
      CurrentUserProvider.$allTransitiveDependencies0;
  static const $allTransitiveDependencies3 =
      CurrentUserProvider.$allTransitiveDependencies1;

  @override
  String debugGetCreateSourceHash() => _$sentMaterialsRequestsHash();

  @$internal
  @override
  $StreamProviderElement<List<MaterialsRequest>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<MaterialsRequest>?> create(Ref ref) {
    return sentMaterialsRequests(ref);
  }
}

String _$sentMaterialsRequestsHash() =>
    r'11a71daf7a6f3cbf41bd482d926775a3a569f35a';

@ProviderFor(receivedMaterialsRequests)
const receivedMaterialsRequestsProvider = ReceivedMaterialsRequestsProvider._();

final class ReceivedMaterialsRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MaterialsRequest>?>,
          List<MaterialsRequest>?,
          Stream<List<MaterialsRequest>?>
        >
    with
        $FutureModifier<List<MaterialsRequest>?>,
        $StreamProvider<List<MaterialsRequest>?> {
  const ReceivedMaterialsRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivedMaterialsRequestsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[
          materialsRequestRepositoryProvider,
          currentUserProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>{
          ReceivedMaterialsRequestsProvider.$allTransitiveDependencies0,
          ReceivedMaterialsRequestsProvider.$allTransitiveDependencies1,
          ReceivedMaterialsRequestsProvider.$allTransitiveDependencies2,
          ReceivedMaterialsRequestsProvider.$allTransitiveDependencies3,
        },
      );

  static const $allTransitiveDependencies0 = materialsRequestRepositoryProvider;
  static const $allTransitiveDependencies1 = currentUserProvider;
  static const $allTransitiveDependencies2 =
      CurrentUserProvider.$allTransitiveDependencies0;
  static const $allTransitiveDependencies3 =
      CurrentUserProvider.$allTransitiveDependencies1;

  @override
  String debugGetCreateSourceHash() => _$receivedMaterialsRequestsHash();

  @$internal
  @override
  $StreamProviderElement<List<MaterialsRequest>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<MaterialsRequest>?> create(Ref ref) {
    return receivedMaterialsRequests(ref);
  }
}

String _$receivedMaterialsRequestsHash() =>
    r'84470b94d4dc4a282767c14111e599ce728747a8';

@ProviderFor(openMaterialsRequests)
const openMaterialsRequestsProvider = OpenMaterialsRequestsProvider._();

final class OpenMaterialsRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MaterialsRequest>?>,
          List<MaterialsRequest>?,
          Stream<List<MaterialsRequest>?>
        >
    with
        $FutureModifier<List<MaterialsRequest>?>,
        $StreamProvider<List<MaterialsRequest>?> {
  const OpenMaterialsRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openMaterialsRequestsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[
          materialsRequestRepositoryProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          OpenMaterialsRequestsProvider.$allTransitiveDependencies0,
        ],
      );

  static const $allTransitiveDependencies0 = materialsRequestRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$openMaterialsRequestsHash();

  @$internal
  @override
  $StreamProviderElement<List<MaterialsRequest>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<MaterialsRequest>?> create(Ref ref) {
    return openMaterialsRequests(ref);
  }
}

String _$openMaterialsRequestsHash() =>
    r'81fb2150bb60b51babcc63d26d2d5264fd3dc47b';

@ProviderFor(selectedMaterialsStatuses)
const selectedMaterialsStatusesProvider = SelectedMaterialsStatusesProvider._();

final class SelectedMaterialsStatusesProvider
    extends
        $FunctionalProvider<
          List<MaterialsStatus>,
          List<MaterialsStatus>,
          List<MaterialsStatus>
        >
    with $Provider<List<MaterialsStatus>> {
  const SelectedMaterialsStatusesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedMaterialsStatusesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedMaterialsStatusesHash();

  @$internal
  @override
  $ProviderElement<List<MaterialsStatus>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<MaterialsStatus> create(Ref ref) {
    return selectedMaterialsStatuses(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MaterialsStatus> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MaterialsStatus>>(value),
    );
  }
}

String _$selectedMaterialsStatusesHash() =>
    r'771ccde53b2148ab2bc35afeb75e9a086a1e9cd8';

@ProviderFor(groupedMaterialsRequests)
const groupedMaterialsRequestsProvider = GroupedMaterialsRequestsProvider._();

final class GroupedMaterialsRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<MaterialsStatus, List<MaterialsRequest>>>,
          Map<MaterialsStatus, List<MaterialsRequest>>,
          Stream<Map<MaterialsStatus, List<MaterialsRequest>>>
        >
    with
        $FutureModifier<Map<MaterialsStatus, List<MaterialsRequest>>>,
        $StreamProvider<Map<MaterialsStatus, List<MaterialsRequest>>> {
  const GroupedMaterialsRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'groupedMaterialsRequestsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[
          materialsRequestRepositoryProvider,
          currentUserProvider,
          selectedMaterialsStatusesProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>{
          GroupedMaterialsRequestsProvider.$allTransitiveDependencies0,
          GroupedMaterialsRequestsProvider.$allTransitiveDependencies1,
          GroupedMaterialsRequestsProvider.$allTransitiveDependencies2,
          GroupedMaterialsRequestsProvider.$allTransitiveDependencies3,
          GroupedMaterialsRequestsProvider.$allTransitiveDependencies4,
        },
      );

  static const $allTransitiveDependencies0 = materialsRequestRepositoryProvider;
  static const $allTransitiveDependencies1 = currentUserProvider;
  static const $allTransitiveDependencies2 =
      CurrentUserProvider.$allTransitiveDependencies0;
  static const $allTransitiveDependencies3 =
      CurrentUserProvider.$allTransitiveDependencies1;
  static const $allTransitiveDependencies4 = selectedMaterialsStatusesProvider;

  @override
  String debugGetCreateSourceHash() => _$groupedMaterialsRequestsHash();

  @$internal
  @override
  $StreamProviderElement<Map<MaterialsStatus, List<MaterialsRequest>>>
  $createElement($ProviderPointer pointer) => $StreamProviderElement(pointer);

  @override
  Stream<Map<MaterialsStatus, List<MaterialsRequest>>> create(Ref ref) {
    return groupedMaterialsRequests(ref);
  }
}

String _$groupedMaterialsRequestsHash() =>
    r'13d6957046b8ca44846c6e504cacc23699ffec0a';

@ProviderFor(MaterialsRequestController)
const materialsRequestControllerProvider =
    MaterialsRequestControllerProvider._();

final class MaterialsRequestControllerProvider
    extends $NotifierProvider<MaterialsRequestController, void> {
  const MaterialsRequestControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'materialsRequestControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$materialsRequestControllerHash();

  @$internal
  @override
  MaterialsRequestController create() => MaterialsRequestController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$materialsRequestControllerHash() =>
    r'6e60bf32743679dbbc061bc0e8f0a8cb9b53b8a4';

abstract class _$MaterialsRequestController extends $Notifier<void> {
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
