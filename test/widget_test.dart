import 'package:flutter_test/flutter_test.dart';
import 'package:dark_tune/main.dart';

void main() {
  testWidgets('DarkTune app Smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DarkTuneApp());
    await tester.pump(const Duration(milliseconds: 500));
  });
}
