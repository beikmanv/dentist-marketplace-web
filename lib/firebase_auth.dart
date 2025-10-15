import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl  = TextEditingController();
  bool busy = false;
  String? err;

  Future<void> _signIn() async {
    setState(() { busy = true; err = null; });
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailCtrl.text.trim(),
        password: passCtrl.text,
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        // quick create for MVP
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailCtrl.text.trim(),
          password: passCtrl.text,
        );
      } else {
        err = e.message;
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Giriş (Login)')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'E-posta (Email)')),
                const SizedBox(height: 8),
                TextField(controller: passCtrl, decoration: const InputDecoration(labelText: 'Şifre (Password)'), obscureText: true),
                const SizedBox(height: 12),
                if (err != null) Text(err!, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 6),
                FilledButton(
                  onPressed: busy ? null : _signIn,
                  child: Text(busy ? '...' : 'Giriş / Kayıt (Sign in / Sign up)'),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
