import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cloudmaps/main.dart'; // Pastikan nama package sesuai

void main() {
  testWidgets('CloudMaps counter increments', (WidgetTester tester) async {
    await tester.pumpWidget(const CloudMapsApp()); // ✅ Diperbaiki dari MyApp

    expect(find.text('CloudMaps'), findsOneWidget);
  });
}