import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'router.dart';
import 'package:easy_localization/easy_localization.dart';

class DentalApp extends ConsumerWidget {
  const DentalApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      routerConfig: router,
      title: 'Dental Marketplace',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF1976D2)),
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
    );
  }
}
