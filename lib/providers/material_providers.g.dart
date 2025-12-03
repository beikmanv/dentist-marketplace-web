// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(materialRepository)
const materialRepositoryProvider = MaterialRepositoryProvider._();

final class MaterialRepositoryProvider
    extends
        $FunctionalProvider<
          MaterialRepository,
          MaterialRepository,
          MaterialRepository
        >
    with $Provider<MaterialRepository> {
  const MaterialRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'materialRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$materialRepositoryHash();

  @$internal
  @override
  $ProviderElement<MaterialRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MaterialRepository create(Ref ref) {
    return materialRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MaterialRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MaterialRepository>(value),
    );
  }
}

String _$materialRepositoryHash() =>
    r'41297d410937c4157e21806f139a66911f9a1183';

@ProviderFor(materials)
const materialsProvider = MaterialsProvider._();

final class MaterialsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Material>>,
          List<Material>,
          Stream<List<Material>>
        >
    with $FutureModifier<List<Material>>, $StreamProvider<List<Material>> {
  const MaterialsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'materialsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[materialRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          MaterialsProvider.$allTransitiveDependencies0,
        ],
      );

  static const $allTransitiveDependencies0 = materialRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$materialsHash();

  @$internal
  @override
  $StreamProviderElement<List<Material>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Material>> create(Ref ref) {
    return materials(ref);
  }
}

String _$materialsHash() => r'd9edb2a5bb5360488c95d012d09881c3ec2d25a3';

@ProviderFor(materialById)
const materialByIdProvider = MaterialByIdFamily._();

final class MaterialByIdProvider
    extends
        $FunctionalProvider<AsyncValue<Material?>, Material?, Stream<Material?>>
    with $FutureModifier<Material?>, $StreamProvider<Material?> {
  const MaterialByIdProvider._({
    required MaterialByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'materialByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = materialRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$materialByIdHash();

  @override
  String toString() {
    return r'materialByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Material?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Material?> create(Ref ref) {
    final argument = this.argument as String;
    return materialById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MaterialByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$materialByIdHash() => r'128c914749135a1e32c1d1425eab8ccd906cf343';

final class MaterialByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Material?>, String> {
  const MaterialByIdFamily._()
    : super(
        retry: null,
        name: r'materialByIdProvider',
        dependencies: const <ProviderOrFamily>[materialRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          MaterialByIdProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  MaterialByIdProvider call(String id) =>
      MaterialByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'materialByIdProvider';
}

@ProviderFor(groupedMaterials)
const groupedMaterialsProvider = GroupedMaterialsProvider._();

final class GroupedMaterialsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MaterialTree>>,
          List<MaterialTree>,
          Stream<List<MaterialTree>>
        >
    with
        $FutureModifier<List<MaterialTree>>,
        $StreamProvider<List<MaterialTree>> {
  const GroupedMaterialsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'groupedMaterialsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[materialRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          GroupedMaterialsProvider.$allTransitiveDependencies0,
        ],
      );

  static const $allTransitiveDependencies0 = materialRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$groupedMaterialsHash();

  @$internal
  @override
  $StreamProviderElement<List<MaterialTree>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<MaterialTree>> create(Ref ref) {
    return groupedMaterials(ref);
  }
}

String _$groupedMaterialsHash() => r'3e49d22b9739cdafcf18b7ac1afbff25d287b93e';

@ProviderFor(MaterialOrderController)
const materialOrderControllerProvider = MaterialOrderControllerProvider._();

final class MaterialOrderControllerProvider
    extends
        $NotifierProvider<MaterialOrderController, Map<String, MaterialOrder>> {
  const MaterialOrderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'materialOrderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$materialOrderControllerHash();

  @$internal
  @override
  MaterialOrderController create() => MaterialOrderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, MaterialOrder> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, MaterialOrder>>(value),
    );
  }
}

String _$materialOrderControllerHash() =>
    r'bd58dfde1fc52f0b1ddfc3fa1fbb3639692f6969';

abstract class _$MaterialOrderController
    extends $Notifier<Map<String, MaterialOrder>> {
  Map<String, MaterialOrder> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<Map<String, MaterialOrder>, Map<String, MaterialOrder>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Map<String, MaterialOrder>,
                Map<String, MaterialOrder>
              >,
              Map<String, MaterialOrder>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
