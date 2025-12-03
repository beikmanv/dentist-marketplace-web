// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userRepository)
const userRepositoryProvider = UserRepositoryProvider._();

final class UserRepositoryProvider
    extends
        $FunctionalProvider<
          u_repo.UserRepository,
          u_repo.UserRepository,
          u_repo.UserRepository
        >
    with $Provider<u_repo.UserRepository> {
  const UserRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userRepositoryHash();

  @$internal
  @override
  $ProviderElement<u_repo.UserRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  u_repo.UserRepository create(Ref ref) {
    return userRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(u_repo.UserRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<u_repo.UserRepository>(value),
    );
  }
}

String _$userRepositoryHash() => r'b86c002c5bc4e02a58fc2910c490b50b441112db';

@ProviderFor(firebaseUser)
const firebaseUserProvider = FirebaseUserProvider._();

final class FirebaseUserProvider
    extends
        $FunctionalProvider<
          AsyncValue<u.FirebaseUser?>,
          u.FirebaseUser?,
          Stream<u.FirebaseUser?>
        >
    with $FutureModifier<u.FirebaseUser?>, $StreamProvider<u.FirebaseUser?> {
  const FirebaseUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseUserProvider',
        isAutoDispose: false,
        dependencies: const <ProviderOrFamily>[userRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          FirebaseUserProvider.$allTransitiveDependencies0,
        ],
      );

  static const $allTransitiveDependencies0 = userRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$firebaseUserHash();

  @$internal
  @override
  $StreamProviderElement<u.FirebaseUser?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<u.FirebaseUser?> create(Ref ref) {
    return firebaseUser(ref);
  }
}

String _$firebaseUserHash() => r'd02523c9d78ff945db72f8f76daba3a7874f2c67';

@ProviderFor(currentUser)
const currentUserProvider = CurrentUserProvider._();

final class CurrentUserProvider
    extends $FunctionalProvider<AsyncValue<u.User?>, u.User?, Stream<u.User?>>
    with $FutureModifier<u.User?>, $StreamProvider<u.User?> {
  const CurrentUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserProvider',
        isAutoDispose: false,
        dependencies: const <ProviderOrFamily>[
          userRepositoryProvider,
          firebaseUserProvider,
        ],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          CurrentUserProvider.$allTransitiveDependencies0,
          CurrentUserProvider.$allTransitiveDependencies1,
        ],
      );

  static const $allTransitiveDependencies0 = userRepositoryProvider;
  static const $allTransitiveDependencies1 = firebaseUserProvider;

  @override
  String debugGetCreateSourceHash() => _$currentUserHash();

  @$internal
  @override
  $StreamProviderElement<u.User?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<u.User?> create(Ref ref) {
    return currentUser(ref);
  }
}

String _$currentUserHash() => r'37aa7708f6a0c9d963b28273470994826f325f8a';

@ProviderFor(userById)
const userByIdProvider = UserByIdFamily._();

final class UserByIdProvider
    extends $FunctionalProvider<AsyncValue<u.User?>, u.User?, Stream<u.User?>>
    with $FutureModifier<u.User?>, $StreamProvider<u.User?> {
  const UserByIdProvider._({
    required UserByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'userByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static const $allTransitiveDependencies0 = userRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$userByIdHash();

  @override
  String toString() {
    return r'userByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<u.User?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<u.User?> create(Ref ref) {
    final argument = this.argument as String;
    return userById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UserByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userByIdHash() => r'8ec638db73a152ed175af69028b3e437118fa9f9';

final class UserByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<u.User?>, String> {
  const UserByIdFamily._()
    : super(
        retry: null,
        name: r'userByIdProvider',
        dependencies: const <ProviderOrFamily>[userRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          UserByIdProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  UserByIdProvider call(String id) =>
      UserByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'userByIdProvider';
}

@ProviderFor(dentists)
const dentistsProvider = DentistsProvider._();

final class DentistsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<u.User>?>,
          List<u.User>?,
          Stream<List<u.User>?>
        >
    with $FutureModifier<List<u.User>?>, $StreamProvider<List<u.User>?> {
  const DentistsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dentistsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[userRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          DentistsProvider.$allTransitiveDependencies0,
        ],
      );

  static const $allTransitiveDependencies0 = userRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$dentistsHash();

  @$internal
  @override
  $StreamProviderElement<List<u.User>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<u.User>?> create(Ref ref) {
    return dentists(ref);
  }
}

String _$dentistsHash() => r'5807a7b05e84c33e1bae7b3b698a07ad07a7598b';

@ProviderFor(labs)
const labsProvider = LabsProvider._();

final class LabsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<u.User>?>,
          List<u.User>?,
          Stream<List<u.User>?>
        >
    with $FutureModifier<List<u.User>?>, $StreamProvider<List<u.User>?> {
  const LabsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labsProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[userRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          LabsProvider.$allTransitiveDependencies0,
        ],
      );

  static const $allTransitiveDependencies0 = userRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$labsHash();

  @$internal
  @override
  $StreamProviderElement<List<u.User>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<u.User>?> create(Ref ref) {
    return labs(ref);
  }
}

String _$labsHash() => r'012322a69afc2e258ef835e65b112c21eb444567';

@ProviderFor(suppliers)
const suppliersProvider = SuppliersProvider._();

final class SuppliersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<u.User>?>,
          List<u.User>?,
          Stream<List<u.User>?>
        >
    with $FutureModifier<List<u.User>?>, $StreamProvider<List<u.User>?> {
  const SuppliersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'suppliersProvider',
        isAutoDispose: true,
        dependencies: const <ProviderOrFamily>[userRepositoryProvider],
        $allTransitiveDependencies: const <ProviderOrFamily>[
          SuppliersProvider.$allTransitiveDependencies0,
        ],
      );

  static const $allTransitiveDependencies0 = userRepositoryProvider;

  @override
  String debugGetCreateSourceHash() => _$suppliersHash();

  @$internal
  @override
  $StreamProviderElement<List<u.User>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<u.User>?> create(Ref ref) {
    return suppliers(ref);
  }
}

String _$suppliersHash() => r'3a67a7333ae2b1e35f1ce443633e518df7eda044';

@ProviderFor(locale)
const localeProvider = LocaleProvider._();

final class LocaleProvider extends $FunctionalProvider<Locale, Locale, Locale>
    with $Provider<Locale> {
  const LocaleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localeHash();

  @$internal
  @override
  $ProviderElement<Locale> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Locale create(Ref ref) {
    return locale(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale>(value),
    );
  }
}

String _$localeHash() => r'd53eec6f316ddb8c177ce647f4ebc247b09bc22e';

@ProviderFor(UserController)
const userControllerProvider = UserControllerProvider._();

final class UserControllerProvider
    extends $AsyncNotifierProvider<UserController, u.User?> {
  const UserControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userControllerHash();

  @$internal
  @override
  UserController create() => UserController();
}

String _$userControllerHash() => r'3725725890e9df61906aa9bb691c7f08f09bd36b';

abstract class _$UserController extends $AsyncNotifier<u.User?> {
  FutureOr<u.User?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<u.User?>, u.User?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<u.User?>, u.User?>,
              AsyncValue<u.User?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
