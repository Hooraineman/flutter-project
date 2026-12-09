import 'package:flutter_test/flutter_test.dart';
import 'package:stitchflow/main.dart';

void main() {
  testWidgets('Shows the StitchFlow app', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab11App());

    expect(find.text('StitchFlow - Lab 11'), findsOneWidget);
    expect(find.text('Sign In'), findsWidgets);
  });
}
