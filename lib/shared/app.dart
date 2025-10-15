import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../core/providers.dart';
import '../router.dart';
import '../auth/auth_screen.dart';

class RootApp extends ConsumerWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dental Marketplace MVP',
      theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB))),
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          if (snap.data == null) return const AuthScreen(); // show Google login

          // Map Firebase user -> demo role so app works now (replace with Firestore profile later)
          final demoDentist = ref.read(repoProvider).users.firstWhere((u) => u.role == Role.dentist);
          ref.read(currentUserProvider.notifier).state = demoDentist;

          return const DentalApp();
        },
      ),
    );
  }
}

class DentalApp extends ConsumerWidget {
  const DentalApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = buildRouter(ref);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Dental Marketplace MVP',
      theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB))),
      routerConfig: router,
    );
  }
}
