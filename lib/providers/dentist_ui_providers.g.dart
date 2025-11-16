// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dentist_ui_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HeroImage)
const heroImageProvider = HeroImageProvider._();

final class HeroImageProvider extends $NotifierProvider<HeroImage, String?> {
  const HeroImageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'heroImageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$heroImageHash();

  @$internal
  @override
  HeroImage create() => HeroImage();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$heroImageHash() => r'2e916a0db1d45878cafc6170efc56551d3e19b99';

abstract class _$HeroImage extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(HeroImageBytes)
const heroImageBytesProvider = HeroImageBytesProvider._();

final class HeroImageBytesProvider
    extends $NotifierProvider<HeroImageBytes, Uint8List?> {
  const HeroImageBytesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'heroImageBytesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$heroImageBytesHash();

  @$internal
  @override
  HeroImageBytes create() => HeroImageBytes();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Uint8List? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Uint8List?>(value),
    );
  }
}

String _$heroImageBytesHash() => r'7e2e82d037046c480caee316205269cdd6d77f1f';

abstract class _$HeroImageBytes extends $Notifier<Uint8List?> {
  Uint8List? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Uint8List?, Uint8List?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Uint8List?, Uint8List?>,
              Uint8List?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
