import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/user.dart' show FirebaseUser;
import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/providers/user_providers.dart';
import 'package:dental_marketplace_mvp/utils/map_apis.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  bool _busy = false;
  bool _redirected = false;
  String? _error;

  // Email/password auth form state
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _passCtrl;
  late final TextEditingController _confirmCtrl;
  late final ValueNotifier<bool>
  _isRegister; // false = sign in, true = register
  UserRole _role = UserRole.dentist; // dentist | lab | supplier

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

  Future<void> _ensureUserDoc(
    WidgetRef ref,
    User fbUser, {
    String? name,
    UserRole? role,
  }) async {
    final controller = ref.read(userControllerProvider.notifier);
    final u = await controller.fetchUser(FirebaseUser(fbUser), name: name, role: role);
    debugPrint("User: ${u?.toJson().prettify()}");
  }

  Future<UserRole?> _chooseRoleDialog() async {
    return showDialog<UserRole>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text('auth.chooseRole'.tr()),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(UserRole.dentist),
            child: const Text('Dentist'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(UserRole.lab),
            child: const Text('Laboratory'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(UserRole.supplier),
            child: const Text('Supplier'),
          ),
        ],
      ),
    );
  }

  Future<void> _googleSignIn(WidgetRef ref) async {
    if (_busy) return;

    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      debugPrint('🔐 Google sign-in started (kIsWeb=$kIsWeb)');
      User user;
      if (kIsWeb) {
        final cred = await FirebaseAuth.instance.signInWithPopup(
          GoogleAuthProvider(),
        );
        user = cred.user!;
      } else {
        final gUser = await GoogleSignIn.instance
            .attemptLightweightAuthentication();
        if (gUser == null) {
          debugPrint('ℹ️ Google sign-in cancelled by user');
          return; // finally will reset _busy
        }
        final credential = GoogleAuthProvider.credential(
          idToken: gUser.authentication.idToken,
        );
        final cred = await FirebaseAuth.instance.signInWithCredential(
          credential,
        );
        user = cred.user!;
      }

      debugPrint('✅ Google sign-in success: uid=${user.uid}');

      // Check if profile exists; if not, ask for a role first (do NOT default to dentist)
      final users = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid);
      final snap = await users.get();
      if (!snap.exists) {
        final chosenRole = await _chooseRoleDialog();
        if (chosenRole == null) {
          // User dismissed dialog; keep them on auth screen
          debugPrint('ℹ️ Role selection cancelled; staying on Auth.');
          return;
        }
        await _ensureUserDoc(
          ref,
          user,
          name: user.displayName,
          role: chosenRole,
        );
        debugPrint('📝 Created user profile with role=$chosenRole');
      }

      Future.delayed(Duration(seconds: 3));

      // Let router redirect to the correct home based on stored role
      if (mounted) context.pushReplacement('/');
    } on FirebaseAuthException catch (e) {
      final msg = e.message ?? e.code;
      debugPrint('❌ FirebaseAuth (google) error: ${e.code} — $msg');
      if (mounted) setState(() => _error = msg);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(msg)));
      }
    } catch (e) {
      debugPrint('❌ Google sign-in error: $e');
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _emailFlow(WidgetRef ref) async {
    if (_busy) return;

    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final email = _emailCtrl.text.trim();
      final pass = _passCtrl.text;
      final confirm = _confirmCtrl.text;
      final isRegister = _isRegister.value;

      if (email.isEmpty || pass.isEmpty) {
        final msg = tr('auth.errors.enterEmailFirst');
        debugPrint('❌ Email/password missing');
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
        }
        return;
      }

      if (isRegister) {
        if (pass != confirm) {
          final msg = tr('auth.errors.passwordsDontMatch');
          debugPrint('❌ Passwords do not match');
          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(msg)));
          }
          return;
        }
        debugPrint('🔐 Registering $email as role=$_role');
        final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email,
          password: pass,
        );

        // Persist profile in Firestore with chosen role
        await _ensureUserDoc(
          ref,
          cred.user!,
          name: _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
          role: _role,
        );

        // Optionally set displayName for convenience
        if (cred.user != null && _nameCtrl.text.trim().isNotEmpty) {
          await cred.user!.updateDisplayName(_nameCtrl.text.trim());
        }

        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(tr('auth.accountCreated'))));
          // Go to role gate; router redirect will place user on the right home
          context.pushReplacement('/');
        }
      } else {
        debugPrint('🔐 Signing in $email');
        final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: pass,
        );
        debugPrint('✅ Sign-in success: uid=${cred.user?.uid}');
        if (mounted) {
          context.pushReplacement('/');
        }
      }
    } on FirebaseAuthException catch (e) {
      final msg = switch (e.code) {
        'email-already-in-use' => tr('auth.errors.emailInUse'),
        'invalid-email' => tr('auth.errors.invalidEmail'),
        'weak-password' => tr('auth.errors.weakPassword'),
        'user-not-found' ||
        'wrong-password' => tr('auth.errors.wrongEmailOrPassword'),
        _ => e.message ?? e.code,
      };
      debugPrint('❌ FirebaseAuth (email) error: ${e.code} — $msg');
      if (mounted) {
        setState(() => _error = msg);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(msg)));
      }
    } catch (e, st) {
      debugPrint('❌ Other email flow error: $e\n$st');
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(currentUserProvider);

    userAsync.when(
      data: (user) {
        if (user != null && !_redirected) {
          _redirected = true; // prevent multiple navigations
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.pushReplacement('/${user.role.name}/home');
          });
        }
      },
      loading: () {},
      error: (_, _) {},
    );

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
      body: userAsync.when(
        data: (u) {
          if (u != null) {
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  'auth.welcome'.tr(),
                  style: const TextStyle(fontSize: 18),
                ),
                actions: appActions(
                  context,
                  ref,
                  includeInbox: false,
                  includeMap: false,
                  includeChat: false,
                ),
              ),
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 12),
                    Text('auth.redirecting'.tr()),
                  ],
                ),
              ),
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'auth.welcome'.tr(),
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          _error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.login),
                      label: Text(
                        _busy
                            ? 'auth.google.signingIn'.tr()
                            : 'auth.google.signIn'.tr(),
                      ),
                      onPressed: () async => await _googleSignIn(ref),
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
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text('auth.tabs.signIn'.tr()),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text('auth.tabs.register'.tr()),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (reg) ...[
                            TextField(
                              controller: _nameCtrl,
                              decoration: InputDecoration(
                                labelText: 'auth.name'.tr(),
                              ),
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<UserRole>(
                              initialValue: _role,
                              items: const [
                                DropdownMenuItem(
                                  value: UserRole.dentist,
                                  child: Text('Dentist'),
                                ),
                                DropdownMenuItem(
                                  value: UserRole.lab,
                                  child: Text('Laboratory'),
                                ),
                                DropdownMenuItem(
                                  value: UserRole.supplier,
                                  child: Text('Supplier'),
                                ),
                              ],
                              onChanged: (v) =>
                                  setState(() => _role = v ?? UserRole.dentist),
                              decoration: InputDecoration(
                                labelText: 'auth.role'.tr(),
                              ),
                            ),
                            const SizedBox(height: 8),
                          ],
                          TextField(
                            controller: _emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              labelText: 'auth.email'.tr(),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _passCtrl,
                            obscureText: true,
                            decoration: InputDecoration(
                              labelText: 'auth.password'.tr(),
                            ),
                          ),
                          if (reg) ...[
                            const SizedBox(height: 8),
                            TextField(
                              controller: _confirmCtrl,
                              obscureText: true,
                              decoration: InputDecoration(
                                labelText: 'auth.confirmPassword'.tr(),
                              ),
                            ),
                          ],
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              FilledButton(
                                onPressed: _busy ? null : () async => _emailFlow(ref),
                                child: _busy ? CircularProgressIndicator() : Text(
                                  reg
                                      ? 'auth.createAccount'.tr()
                                      : 'auth.signIn'.tr(),
                                ),
                              ),
                              const SizedBox(width: 12),
                              TextButton(
                                onPressed: () async {
                                  if (_emailCtrl.text.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'auth.errors.enterEmailFirst'.tr(),
                                        ),
                                      ),
                                    );
                                    return;
                                  }
                                  await FirebaseAuth.instance
                                      .sendPasswordResetEmail(
                                        email: _emailCtrl.text.trim(),
                                      );
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('auth.resetSent'.tr()),
                                      ),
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
        },
        error: (e, _) => Text('$e'),
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
    );
  }
}
