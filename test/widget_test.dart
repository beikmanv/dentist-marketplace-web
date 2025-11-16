import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dental_marketplace_mvp/main.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
void main() {
  testWidgets('App boots without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: RootApp()));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
