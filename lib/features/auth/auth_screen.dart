import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../core/app_actions.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  bool _busy = false;
  String? _error;

  // Email/password auth form state
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _passCtrl;
  late final TextEditingController _confirmCtrl;
  late final ValueNotifier<bool> _isRegister; // false = sign in, true = register
  String _role = 'dentist'; // dentist | lab | supplier

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _emailCtrl = TextEditingController();
    _passCtrl = TextEditingController();
    _confirmCtrl = TextEditingController();
    _isRegister = ValueNotifier<bool>(false);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    _isRegister.dispose();
    super.dispose();
  }

  Future<void> _ensureUserDoc(User fbUser, {String? name, String? role}) async {
    final users = FirebaseFirestore.instance.collection('users').doc(fbUser.uid);
    final snap = await users.get();
    if (!snap.exists) {
      await users.set({
        'name': name ?? fbUser.displayName ?? fbUser.email ?? '—',
        'role': (role ?? 'dentist'),
        'about': fbUser.email,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  Future<void> _googleSignIn() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      User user;
      if (kIsWeb) {
        final cred = await FirebaseAuth.instance.signInWithPopup(GoogleAuthProvider());
        user = cred.user!;
      } else {
        final gUser = await GoogleSignIn().signIn();
        if (gUser == null) {
          setState(() => _busy = false);
          return;
        }
        final gAuth = await gUser.authentication;
        final credential = GoogleAuthProvider.credential(
          accessToken: gAuth.accessToken,
          idToken: gAuth.idToken,
        );
        final cred = await FirebaseAuth.instance.signInWithCredential(credential);
        user = cred.user!;
      }

      // Create /users/{uid} if missing (default role = dentist)
      await _ensureUserDoc(user, role: 'dentist');

      // Let router redirect from /auth based on Firestore role
      if (mounted) context.go('/auth');
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _emailFlow() async {
    setState(() {
      _busy = true;
      _error = null;
    });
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
        // Create user profile with chosen role
        await _ensureUserDoc(
          cred.user!,
          name: _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
          role: _role,
        );
        // Optional: verification (can be enabled later if needed)
        // await cred.user!.sendEmailVerification();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('auth.accountCreated'.tr())),
          );
          // Router will redirect from /auth based on role
          context.go('/auth');
        }
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _emailCtrl.text.trim(),
          password: _passCtrl.text,
        );
        if (mounted) {
          // Router will redirect from /auth based on role
          context.go('/auth');
        }
      }
    } on FirebaseAuthException catch (e) {
      final msg = switch (e.code) {
        'email-already-in-use' => tr('auth.errors.emailInUse'),
        'invalid-email' => tr('auth.errors.invalidEmail'),
        'weak-password' => tr('auth.errors.weakPassword'),
        'user-not-found' || 'wrong-password' => tr('auth.errors.wrongEmailOrPassword'),
        _ => e.message ?? e.code,
      };
      setState(() => _error = msg);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('auth.title'.tr()),
        actions: appActions(
          context,
          ref,
          includeInbox: false,
          includeMap: false,
          includeChat: false,
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('auth.welcome'.tr(), style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 16),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(_error!, style: const TextStyle(color: Colors.red)),
                  ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.login),
                  label: Text(_busy ? 'auth.google.signingIn'.tr() : 'auth.google.signIn'.tr()),
                  onPressed: _busy ? null : _googleSignIn,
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
                      if (reg) ...[
                        TextField(
                          controller: _nameCtrl,
                          decoration: InputDecoration(labelText: 'auth.name'.tr()),
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          value: _role,
                          items: const [
                            DropdownMenuItem(value: 'dentist', child: Text('Dentist')),
                            DropdownMenuItem(value: 'lab', child: Text('Laboratory')),
                            DropdownMenuItem(value: 'supplier', child: Text('Supplier')),
                          ],
                          onChanged: (v) => setState(() => _role = v ?? 'dentist'),
                          decoration: InputDecoration(labelText: 'auth.role'.tr()),
                        ),
                        const SizedBox(height: 8),
                      ],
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
                            onPressed: _busy ? null : _emailFlow,
                            child: Text(reg ? 'auth.createAccount'.tr() : 'auth.signIn'.tr()),
                          ),
                          const SizedBox(width: 12),
                          TextButton(
                            onPressed: () async {
                              if (_emailCtrl.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('auth.errors.enterEmailFirst'.tr())),
                                );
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
      ),
    );
  }
}
