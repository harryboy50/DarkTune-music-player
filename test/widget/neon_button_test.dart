import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dark_tune/core/widgets/neon_button.dart';

void main() {
  group('NeonButton Widget Tests', () {
    testWidgets('Displays label and triggers onPressed callback', (WidgetTester tester) async {
      bool pressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NeonButton(
              label: 'PLAY NOW',
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );

      expect(find.text('PLAY NOW'), findsOneWidget);

      await tester.tap(find.text('PLAY NOW'));
      expect(pressed, true);
    });
  });
}
