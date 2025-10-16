import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SupplierHomeScreen extends StatelessWidget {
  const SupplierHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Supplier Home')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.inbox),
              title: const Text('RFQ Feed'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/supplier/rfqs'),
            ),
          ),
        ]),
      ),
    );
  }
}
