// The claims the 10.6 and 10.8 P5 videos make, checked against real Flutter.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:navigation_drill/main.dart';

void main() {
  testWidgets('10.6 P1 -- push puts a card on, pop takes it off', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.tap(find.text('Open A'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open C'));
    await tester.pumpAndSettle();
    expect(find.text('Screen C'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('10.6 P2 -- pushReplacement leaves nothing underneath', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsNothing);
    expect(find.text('Start'), findsNothing);
  });

  testWidgets('10.8 P5 -- cancel, outside tap, then sign out', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Signed in as Sara'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign out'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(5, 5)); // outside the dialog: null
    await tester.pumpAndSettle();
    expect(find.text('Signed in as Sara'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Signed out'), findsOneWidget);
  });
}
