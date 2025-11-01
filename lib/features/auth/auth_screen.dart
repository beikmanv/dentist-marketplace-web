import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import 'package:easy_localization/easy_localization.dart';
import '../../core/app_actions.dart';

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

  // Email/password auth form state
  late final TextEditingController _emailCtrl;
  late final TextEditingController _passCtrl;
  late final TextEditingController _confirmCtrl;
  late final ValueNotifier<bool> _isRegister; // false = sign in, true = register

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
  void initState() {
    super.initState();
    _emailCtrl = TextEditingController();
    _passCtrl = TextEditingController();
    _confirmCtrl = TextEditingController();
    _isRegister = ValueNotifier<bool>(false);
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    _isRegister.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('auth.title'.tr()),
        actions: appActions(
          context,
          ref,
          includeInbox: true,
          includeMap: true,
          includeChat: true,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('auth.welcome'.tr(), style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 16),
              if (_error != null)
                Text(_error!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.login),
                label: Text(_busy ? 'auth.google.signingIn'.tr() : 'auth.google.signIn'.tr()),
                onPressed: _busy ? null : _signIn,
              ),

              const SizedBox(height: 24),
              ValueListenableBuilder<bool>(
                valueListenable: _isRegister,
                builder: (context, reg, _) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: ToggleButtons(
                        isSelected: [!reg, reg],
                        onPressed: (i) => _isRegister.value = (i == 1),
                        children: [
                          Padding(padding: const EdgeInsets.all(8), child: Text('auth.tabs.signIn'.tr())),
                          Padding(padding: const EdgeInsets.all(8), child: Text('auth.tabs.register'.tr())),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(labelText: 'auth.email'.tr()),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _passCtrl,
                      obscureText: true,
                      decoration: InputDecoration(labelText: 'auth.password'.tr()),
                    ),
                    if (reg) ...[
                      const SizedBox(height: 8),
                      TextField(
                        controller: _confirmCtrl,
                        obscureText: true,
                        decoration: InputDecoration(labelText: 'auth.confirmPassword'.tr()),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        FilledButton(
                          onPressed: _busy ? null : () async {
                            try {
                              if (_isRegister.value) {
                                if (_passCtrl.text != _confirmCtrl.text) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('auth.errors.passwordsDontMatch'.tr())),
                                  );
                                  return;
                                }
                                final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                                  email: _emailCtrl.text.trim(),
                                  password: _passCtrl.text,
                                );
                                await cred.user!.sendEmailVerification();
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('auth.verifyEmail'.tr())),
                                  );
                                }
                              } else {
                                final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
                                  email: _emailCtrl.text.trim(),
                                  password: _passCtrl.text,
                                );
                                final user = cred.user!;
                                ref.read(currentUserProvider.notifier).state = AppUser(
                                  id: user.uid,
                                  name: user.email ?? 'Dentist',
                                  role: Role.dentist,
                                  location: const LatLng(36.2021, 36.1600),
                                  about: user.email,
                                  rating: 0,
                                );
                                if (context.mounted) context.go('/');
                              }
                            } on FirebaseAuthException catch (e) {
                              final msg = switch (e.code) {
                                'email-already-in-use' => tr('auth.errors.emailInUse'),
                                'invalid-email' => tr('auth.errors.invalidEmail'),
                                'weak-password' => tr('auth.errors.weakPassword'),
                                'user-not-found' || 'wrong-password' => tr('auth.errors.wrongEmailOrPassword'),
                                _ => e.message ?? e.code,
                              };
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
                              }
                            }
                          },
                          child: Text(_isRegister.value ? 'auth.createAccount'.tr() : 'auth.signIn'.tr()),
                        ),
                        const SizedBox(width: 12),
                        TextButton(
                          onPressed: () async {
                            if (_emailCtrl.text.isEmpty) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('auth.errors.enterEmailFirst'.tr())),
                                );
                              }
                              return;
                            }
                            await FirebaseAuth.instance
                                .sendPasswordResetEmail(email: _emailCtrl.text.trim());
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('auth.resetSent'.tr())),
                              );
                            }
                          },
                          child: Text('auth.forgot'.tr()),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
