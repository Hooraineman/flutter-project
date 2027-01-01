import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stitchflow/app.dart';

void main() {
  testWidgets('StitchFlow splash screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const StitchFlowApp());

    expect(find.text('StitchFlow'), findsOneWidget);

    // Dispose the splash screen before its navigation timer fires.
    await tester.pumpWidget(const SizedBox.shrink());

    await tester.pump(const Duration(seconds: 2));
  });
}