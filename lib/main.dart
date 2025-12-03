import 'dart:math';
import 'dart:ui' as ui;
import 'package:dental_marketplace_mvp/providers/router_providers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'shared/firebase_options.dart';

/// Riverpod observer to log provider lifecycle and value changes
final class LogObserver extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    final log =
        '🟡 [Provider] ${context.provider.name ?? context.runtimeType} -> $newValue';
    final isTruncated = log.length > 2048;
    debugPrint('${log.substring(0, min(log.length, 2048))}${isTruncated ? '...(truncated)' : ''}');
  }

  @override
  void didAddProvider(ProviderObserverContext context, Object? value) {
    final log =
        '🟢 [Provider add] ${context.provider.name ?? context.runtimeType} -> $value';
    final isTruncated = log.length > 2048;
    debugPrint('${log.substring(0, min(log.length, 2048))}${isTruncated ? '...(truncated)' : ''}');
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    debugPrint(
      '🔴 [Provider dispose] ${context.provider.name ?? context.provider.runtimeType}',
    );
  }

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    debugPrint(
      '🔴 [Provider fail] ${context.provider.name ?? context.provider.runtimeType} -> $error',
    );
  }
}

Future<void> initFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // 👇 Toggle this for local testing
  const bool useEmulators = false; // set to true when using local emulators

  // ignore: dead_code
  if (useEmulators) {
    const host = '127.0.0.1';
    assert(() {
      FirebaseAuth.instance.useAuthEmulator(host, 9099);
      FirebaseFirestore.instance.useFirestoreEmulator(host, 8082);
      debugPrint('🔥 Connected to local Firebase emulators');
      return true;
    }());
  } else {
    debugPrint('☁️ Connected to real Firebase project');
  }
}

/// Root wrapper that applies routing + localization context
class RootApp extends ConsumerWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Dental Marketplace',
      routerDelegate: router.routerDelegate,
      routeInformationParser: router.routeInformationParser,
      routeInformationProvider: router.routeInformationProvider,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    );
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();

  // Global error logging
  FlutterError.onError = (details) {
    debugPrint('❌ [FlutterError] ${details.exception}');
    FlutterError.dumpErrorToConsole(details);
  };
  ui.PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('❌ [ZoneError] $error');
    debugPrintStack(stackTrace: stack);
    return true;
  };

  await initFirebase();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('tr'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('tr'),
      useOnlyLangCode: true,
      saveLocale: true,
      child: ProviderScope(observers: [LogObserver()], child: RootApp()),
    ),
  );
}
