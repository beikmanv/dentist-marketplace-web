
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignInPrompt extends StatelessWidget {
  final String? title;

  const SignInPrompt({
    super.key,
    this.title
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: title != null ? Text(title!) : null, leading: title != null ? null : IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: 'common.back'.tr(),
        onPressed: () {
          final router = GoRouter.of(context);
          if (router.canPop()) {
            router.pop();
          }
        },
      )),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline, size: 48),
              const SizedBox(height: 12),
              Text('auth.required'.tr()),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.go('/auth'),
                child: Text('auth.signIn'.tr()),
              ),
            ],
          ),
        ),
      );
  }
}