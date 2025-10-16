import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'shared/router.dart';

void main() {
  runApp(const ProviderScope(child: RootApp()));
}

class RootApp extends ConsumerWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(routerConfig: router, title: 'Dental Marketplace');
  }
}
