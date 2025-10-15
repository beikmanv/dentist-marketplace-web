import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

import '../core/providers.dart';
import '../data/models.dart';               // Role
import './router.dart';
import '../features/auth/auth_screen.dart';

// Expose Firebase auth state via Riverpod
final firebaseUserProvider = StreamProvider<fb.User?>(
      (ref) => fb.FirebaseAuth.instance.authStateChanges(),
);

class RootApp extends ConsumerWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(firebaseUserProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dental Marketplace MVP',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
      ),
      home: auth.when(
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (e, _) => Scaffold(
          body: Center(child: Text('Auth error: $e')),
        ),
        data: (fb.User? user) {
          if (user == null) {
            // Signed out → show Google login
            return const AuthScreen();
          }

          // Signed in → set demo role AFTER the frame (avoids write-during-build)
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final current = ref.read(currentUserProvider);
            if (current == null) {
              final demoDentist = ref
                  .read(repoProvider)
                  .users
                  .firstWhere((u) => u.role == Role.dentist);
              ref.read(currentUserProvider.notifier).state = demoDentist;
            }
          });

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
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
      ),
      routerConfig: router,
    );
  }
}
