import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:Sentinel/main.dart';

void main() {
  testWidgets('Time tracking functionality test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the total time starts at 0.
    expect(find.text('0h 0m'), findsOneWidget);

    // Tap the '+10m' button and trigger a frame.
    await tester.tap(find.widgetWithText(ElevatedButton, '+10m'));
    await tester.pump();

    // Verify that the total time has incremented by 10 minutes.
    expect(find.text('0h 10m'), findsOneWidget);

    // Tap the '+45m' button and trigger a frame.
    await tester.tap(find.widgetWithText(ElevatedButton, '+45m'));
    await tester.pump();

    // Verify that the total time has incremented by 45 minutes.
    expect(find.text('0h 55m'), findsOneWidget);

    // Tap the '+2h' button and trigger a frame.
    await tester.tap(find.widgetWithText(ElevatedButton, '+2h'));
    await tester.pump();

    // Verify that the total time has incremented by 2 hours.
    expect(find.text('2h 55m'), findsOneWidget);

    // Enter a value in the text field.
    await tester.enterText(find.byType(TextField), '15');

    // Tap the 'Add Manual Time' button and trigger a frame.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add Manual Time'));
    await tester.pump();

    // Verify that the total time has been updated with the manual input.
    expect(find.text('3h 10m'), findsOneWidget);
  });
}
