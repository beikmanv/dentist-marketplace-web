// lib/features/dentist/dentist_home_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DentistHomeScreen extends StatelessWidget {
  const DentistHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dentist Home')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          _Card('Material Order', Icons.shopping_cart,
                  () => context.push('/material/new')),
          const SizedBox(height: 12),
          _Card('Request Laboratory', Icons.biotech,
                  () => context.push('/lab/list')),
        ]),
      ),
    );
  }
}
class _Card extends StatelessWidget {
  final String title; final IconData icon; final VoidCallback onTap;
  const _Card(this.title, this.icon, this.onTap, {super.key});
  @override Widget build(BuildContext c) => Card(
    child: ListTile(leading: Icon(icon), title: Text(title), trailing: const Icon(Icons.chevron_right), onTap: onTap),
  );
}
