// lib/main.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'shared/app.dart';
import 'shared/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> initFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // 👇 Toggle this for local testing
  const bool useEmulators = false; // ← change to true when you want local emulators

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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await initFirebase(); // ✅ call our function instead of Firebase.initializeApp()

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('tr'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('tr'),
      useOnlyLangCode: true, // ✅ keep this important line
      saveLocale: true,
      child: const ProviderScope(child: DentalApp()),
    ),
  );
}
