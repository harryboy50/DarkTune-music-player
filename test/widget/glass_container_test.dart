import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dark_tune/core/widgets/glass_container.dart';

void main() {
  group('GlassContainer Widget Tests', () {
    testWidgets('Renders child content and triggers onTap handler', (WidgetTester tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: GlassContainer(
              onTap: () => tapped = true,
              child: const Text('Glass Content'),
            ),
          ),
        ),
      );

      expect(find.text('Glass Content'), findsOneWidget);

      await tester.tap(find.text('Glass Content'));
      expect(tapped, true);
    });
  });
}
