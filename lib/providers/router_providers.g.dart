// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'router_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(router)
const routerProvider = RouterProvider._();

final class RouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  const RouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'routerProvider',
        isAutoDispose: false,
        dependencies: const <ProviderOrFamily>[currentUserProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          RouterProvider.$allTransitiveDependencies0,
          RouterProvider.$allTransitiveDependencies1,
          RouterProvider.$allTransitiveDependencies2,
        ],
      );

  static const $allTransitiveDependencies0 = currentUserProvider;
  static const $allTransitiveDependencies1 =
      CurrentUserProvider.$allTransitiveDependencies0;
  static const $allTransitiveDependencies2 =
      CurrentUserProvider.$allTransitiveDependencies1;

  @override
  String debugGetCreateSourceHash() => _$routerHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return router(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$routerHash() => r'd10fc2225aaad543f955330ec440875812adf913';
