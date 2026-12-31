import 'package:flutter_test/flutter_test.dart';
import 'package:shnit/main.dart';

void main() {
  testWidgets('SHNIT app renders title', (WidgetTester tester) async {
    await tester.pumpWidget(const ShnitApp());
    expect(find.text('SHNIT'), findsOneWidget);
  });
}
