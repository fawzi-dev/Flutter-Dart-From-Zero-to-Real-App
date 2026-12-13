// The claims the 10.5 P2 and P3 videos make, checked against real Flutter.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:keys_playground/main.dart';

/// The same screen with each kind of key, so every claim is tested on one app.
class Screen extends StatefulWidget {
  const Screen({super.key, required this.keyFor});
  final Key? Function(int index, String name) keyFor;
  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
  final names = ['Sara', 'Peshawa', 'Nour'];
  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => setState(() => names.removeAt(0)),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) => TickRow(
          key: widget.keyFor(index, names[index]),
          name: names[index],
        ),
      ),
    ),
  );
}

bool ticked(WidgetTester t, String name) => t
    .widget<CheckboxListTile>(find.widgetWithText(CheckboxListTile, name))
    .value!;

Future<void> tickSaraThenDeleteHer(WidgetTester t) async {
  await t.tap(find.text('Sara'));
  await t.pump();
  expect(ticked(t, 'Sara'), isTrue);
  await t.tap(find.byIcon(Icons.delete_outline));
  await t.pump();
  expect(find.text('Sara'), findsNothing);
}

void main() {
  testWidgets('10.5 P2 -- no key: the tick stays in the first seat', (t) async {
    await t.pumpWidget(Screen(keyFor: (index, name) => null));
    await tickSaraThenDeleteHer(t);
    expect(ticked(t, 'Peshawa'), isTrue);
  });

  testWidgets('10.5 P3 -- ValueKey(index): still the seat, still wrong', (
    t,
  ) async {
    await t.pumpWidget(Screen(keyFor: (index, name) => ValueKey(index)));
    await tickSaraThenDeleteHer(t);
    expect(ticked(t, 'Peshawa'), isTrue);
  });

  testWidgets('10.5 P3 -- ValueKey(name): the tick leaves with Sara', (
    t,
  ) async {
    await t.pumpWidget(Screen(keyFor: (index, name) => ValueKey(name)));
    await tickSaraThenDeleteHer(t);
    expect(ticked(t, 'Peshawa'), isFalse);
    expect(ticked(t, 'Nour'), isFalse);
  });

  testWidgets('lib/ (= step_02) is the fixed app', (t) async {
    await t.pumpWidget(const MyApp());
    await tickSaraThenDeleteHer(t);
    expect(ticked(t, 'Peshawa'), isFalse);
  });
}
