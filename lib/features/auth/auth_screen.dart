import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../core/providers.dart';
import '../../data/models.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  bool _busy = false;
  String? _error;

  Future<void> _signIn() async {
    setState(() { _busy = true; _error = null; });
    try {
      User user;
      if (kIsWeb) {
        // Web: Firebase popup (no clientId meta needed)
        final provider = GoogleAuthProvider();
        final cred = await FirebaseAuth.instance.signInWithPopup(provider);
        user = cred.user!;
      } else {
        // Mobile/Desktop: google_sign_in + Firebase credential
        final gUser = await GoogleSignIn().signIn();
        if (gUser == null) { setState(() => _busy = false); return; }
        final gAuth = await gUser.authentication;
        final credential = GoogleAuthProvider.credential(
          accessToken: gAuth.accessToken, idToken: gAuth.idToken,
        );
        final cred = await FirebaseAuth.instance.signInWithCredential(credential);
        user = cred.user!;
      }

      // Map Firebase user to our AppUser (default to Dentist for MVP)
      final appUser = AppUser(
        id: user.uid,
        name: user.displayName ?? user.email ?? 'Dentist',
        role: Role.dentist,
        location: const LatLng(36.2021, 36.1600), // Hatay
        about: user.email,
        rating: 0,
      );
      ref.read(currentUserProvider.notifier).state = appUser;
      if (mounted) context.go('/'); // assumes '/' -> RoleGate
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Welcome to Dental Marketplace', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 16),
              if (_error != null)
                Text(_error!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.login),
                label: Text(_busy ? 'Signing in...' : 'Sign in with Google'),
                onPressed: _busy ? null : _signIn,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
