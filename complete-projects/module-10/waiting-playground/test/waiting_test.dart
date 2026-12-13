// The claims the 10.7 videos make, checked against real Flutter.
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:waiting_playground/main.dart';

void main() {
  test('10.7 P1 -- cookOrder hands back a Future at once', () {
    final order = cookOrder();
    expect(order, isA<Future<String>>());
    expect('$order', "Instance of 'Future<String>'");
  });

  test(
    '10.7 P2 / P3 -- await collects the plain String the kitchen returned',
    () async {
      expect(await cookOrder(), 'Falafel wrap');
    },
  );

  testWidgets('10.7 P4 -- with await, order() waits for the kitchen', (
    tester,
  ) async {
    final log = <String>[];
    final saved = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) => log.add(message ?? '');

    Future<void> order() async {
      debugPrint('Order placed');
      final food = await cookOrder();
      debugPrint('got: $food');
    }

    final done = order();
    await tester.pump(const Duration(seconds: 2));
    await done;
    debugPrint = saved;

    expect(log, [
      'Order placed',
      'Kitchen: started',
      'Kitchen: done',
      'got: Falafel wrap',
    ]);
  });

  testWidgets('10.7 P4 -- without await, order() carries straight on', (
    tester,
  ) async {
    final log = <String>[];
    final saved = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) => log.add(message ?? '');

    Future<void> order() async {
      debugPrint('Order placed');
      cookOrder();
      debugPrint('Reading the menu');
    }

    await order();
    await tester.pump(const Duration(seconds: 2));
    debugPrint = saved;

    expect(log, [
      'Order placed',
      'Kitchen: started',
      'Reading the menu',
      'Kitchen: done',
    ]);
  });

  testWidgets('10.7 P5 -- the app keeps working while one method waits', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Order'));
    await tester.pump();
    expect(find.text('Waiting for the buzzer...'), findsOneWidget);

    await tester.tap(find.text('Chat (0)')); // tapped while waiting
    await tester.pump();
    expect(find.text('Chat (1)'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Ready: Falafel wrap'), findsOneWidget);
  });
}
