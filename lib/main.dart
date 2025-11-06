// lib/main.dart
import 'dart:ui' as ui;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'core/providers.dart';
import 'shared/app.dart';
import 'shared/firebase_options.dart';
import 'shared/router.dart';

/// Riverpod observer to log provider lifecycle and value changes
class LogObserver extends ProviderObserver {
  @override
  void didUpdateProvider(ProviderBase provider, Object? previousValue, Object? newValue, ProviderContainer container) {
    debugPrint('🟡 [Provider] ${provider.name ?? provider.runtimeType} -> $newValue');
  }
  @override
  void didAddProvider(ProviderBase provider, Object? value, ProviderContainer container) {
    debugPrint('🟢 [Provider add] ${provider.name ?? provider.runtimeType} -> $value');
  }
  @override
  void didDisposeProvider(ProviderBase provider, ProviderContainer container) {
    debugPrint('🔴 [Provider dispose] ${provider.name ?? provider.runtimeType}');
  }
}

Future<void> initFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // 👇 Toggle this for local testing
  const bool useEmulators = false; // set to true when using local emulators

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
    ref.watch(authBinderProvider); // keep currentUserProvider in sync
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Dental Marketplace',
      routerConfig: router,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
    );
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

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

  await EasyLocalization.ensureInitialized();
  await initFirebase();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('tr'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('tr'),
      useOnlyLangCode: true,
      saveLocale: true,
      child: ProviderScope(
        observers: [LogObserver()],
        child: RootApp(),
      ),
    ),
  );
}
