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
          AsyncValue<MaterialRepository>,
          MaterialRepository,
          FutureOr<MaterialRepository>
        >
    with
        $FutureModifier<MaterialRepository>,
        $FutureProvider<MaterialRepository> {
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
  $FutureProviderElement<MaterialRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MaterialRepository> create(Ref ref) {
    return materialRepository(ref);
  }
}

String _$materialRepositoryHash() =>
    r'9ff5916416b85dd8bca1f835e5bc5df69ac4460f';

@ProviderFor(materials)
const materialsProvider = MaterialsProvider._();

final class MaterialsProvider
    extends $FunctionalProvider<List<Material>, List<Material>, List<Material>>
    with $Provider<List<Material>> {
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
  $ProviderElement<List<Material>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Material> create(Ref ref) {
    return materials(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Material> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Material>>(value),
    );
  }
}

String _$materialsHash() => r'dac63fe16984648cbbe07945656d5ad1c3c6d2f4';

@ProviderFor(materialsTree)
const materialsTreeProvider = MaterialsTreeProvider._();

final class MaterialsTreeProvider
    extends
        $FunctionalProvider<
          List<MaterialTreeNode>,
          List<MaterialTreeNode>,
          List<MaterialTreeNode>
        >
    with $Provider<List<MaterialTreeNode>> {
  const MaterialsTreeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'materialsTreeProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[materialRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          MaterialsTreeProvider.$allTransitiveDependencies0,
        ],
      );

  static const $allTransitiveDependencies0 = materialRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$materialsTreeHash();

  @$internal
  @override
  $ProviderElement<List<MaterialTreeNode>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<MaterialTreeNode> create(Ref ref) {
    return materialsTree(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MaterialTreeNode> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MaterialTreeNode>>(value),
    );
  }
}

String _$materialsTreeHash() => r'611ec3d50bac15bfe1c0f49f80216420c770ebd0';

@ProviderFor(normalizedMaterials)
const normalizedMaterialsProvider = NormalizedMaterialsFamily._();

final class NormalizedMaterialsProvider
    extends $FunctionalProvider<List<Material>, List<Material>, List<Material>>
    with $Provider<List<Material>> {
  const NormalizedMaterialsProvider._({
    required NormalizedMaterialsFamily super.from,
    required List<CatalogMaterial> super.argument,
  }) : super(
         retry: null,
         name: r'normalizedMaterialsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = materialRepositoryProvider;
  static const $allTransitiveDependencies1 = localeProvider;

  @override
  String debugGetCreateSourceHash() => _$normalizedMaterialsHash();

  @override
  String toString() {
    return r'normalizedMaterialsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<List<Material>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Material> create(Ref ref) {
    final argument = this.argument as List<CatalogMaterial>;
    return normalizedMaterials(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Material> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Material>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is NormalizedMaterialsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$normalizedMaterialsHash() =>
    r'3f1ace4a0c73c1442d8b07e1af53d711066bfcff';

final class NormalizedMaterialsFamily extends $Family
    with $FunctionalFamilyOverride<List<Material>, List<CatalogMaterial>> {
  const NormalizedMaterialsFamily._()
    : super(
        retry: null,
        name: r'normalizedMaterialsProvider',
        dependencies: const <ProviderOrFamily>[
          materialRepositoryProvider,
          localeProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          NormalizedMaterialsProvider.$allTransitiveDependencies0,
          NormalizedMaterialsProvider.$allTransitiveDependencies1,
        ],
        isAutoDispose: true,
      );

  NormalizedMaterialsProvider call(List<CatalogMaterial> items) =>
      NormalizedMaterialsProvider._(argument: items, from: this);

  @override
  String toString() => r'normalizedMaterialsProvider';
}
