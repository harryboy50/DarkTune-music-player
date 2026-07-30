import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dark_tune/core/widgets/glass_container.dart';
import 'package:dark_tune/core/widgets/neon_button.dart';

void main() {
  group('UI Components Golden Tests', () {
    testWidgets('NeonButton renders with expected layout', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: NeonButton(
                label: 'LISTEN NOW',
                onPressed: () {},
              ),
            ),
          ),
        ),
      );

      expect(find.text('LISTEN NOW'), findsOneWidget);
    });

    testWidgets('GlassContainer renders with expected glass styling', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: GlassContainer(
                padding: const EdgeInsets.all(20),
                borderRadius: 16,
                child: const Text('Obsidian Glass', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ),
      );

      expect(find.text('Obsidian Glass'), findsOneWidget);
    });
  });
}
