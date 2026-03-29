import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:adaptive_layout/main.dart';

void main() {
  testWidgets('App builds and shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Adaptive Layout'), findsOneWidget);
  });

  testWidgets('Header banner is displayed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Header Content'), findsOneWidget);
  });

  testWidgets('Main items are listed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Main Item 1'), findsOneWidget);
  });
}
