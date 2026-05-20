import 'package:flutter_test/flutter_test.dart';
import 'package:lingoflash/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const LingoFlashApp());
    expect(find.text('Study'), findsOneWidget);
  });
}
