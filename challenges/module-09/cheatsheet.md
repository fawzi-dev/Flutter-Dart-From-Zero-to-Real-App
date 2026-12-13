# Cheat Sheet — State & Interaction (Module 9)

## The loop
> **Change the data → call `setState` → Flutter re-runs `build` → screen matches data.**

## Stateful widget
```dart
class Counter extends StatefulWidget {
  const Counter({super.key});
  @override
  State<Counter> createState() => _CounterState();
}
class _CounterState extends State<Counter> {
  int count = 0;                          // state lives here
  void increment() => setState(() => count++);
  @override
  Widget build(BuildContext context) => Text('$count');
}
```

## Buttons
```dart
ElevatedButton(onPressed: increment, child: const Text('Go'))  // pass, don't call
FilledButton.icon(onPressed: doThing, icon: const Icon(Icons.add), label: const Text('Add'))
IconButton(onPressed: doThing, icon: const Icon(Icons.delete), tooltip: 'Delete')
// onPressed: null  -> disabled button
```

## Making anything tappable
```dart
GestureDetector(onTap: doThing, child: anyWidget)              // no feedback
InkWell(onTap: doThing, borderRadius: BorderRadius.circular(12),
        child: anyWidget)                                      // with the ripple

class TierChip extends StatelessWidget {
  final VoidCallback onTap;        // a function that takes and returns nothing
  const TierChip({super.key, required this.onTap});
  ...
}
```

## A widget that might not be there
```dart
Column(children: [
  const Text('Result'),
  if (isDoubles) const Text('DOUBLES!'),   // collection if: present, or absent
])
```

## Text input
```dart
class _FormState extends State<Form_> {
  final controller = TextEditingController();       // FIELD, not in build
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(context) => TextField(
    controller: controller,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(labelText: 'Amount', errorText: error),
  );
}
final n = double.tryParse(controller.text);   // null-check bad input
```

## The input family (value + onChanged)

Pick the control by the problem it solves:

| Problem | Fix | Lesson |
|---|---|---|
| Delivery must be one of three known methods | `DropdownButton` | 9.6 P4 |
| Reminder is an on/off preference | `SwitchListTile` | 9.6 P5 |
| Booking needs explicit, initially unchecked agreement | `CheckboxListTile` | 9.6 P6 |
| Height must stay within a numeric range | `Slider` | 9.8 P2 |
| Two short choices should both stay visible | `SegmentedButton` | 9.8 P3 |

All five read the current State value and report changes through a callback; the callback uses `setState` to update it.

```dart
Switch(value: on, onChanged: (v) => setState(() => on = v))
Slider(value: x, min: 0, max: 100, onChanged: (v) => setState(() => x = v))
SegmentedButton(segments: [...], selected: {choice},
  onSelectionChanged: (s) => setState(() => choice = s.first))
```

## Feedback
```dart
// A SnackBar tells the user something. action: is optional.
ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  content: Text('Deleted $name'),
  action: SnackBarAction(label: 'UNDO', onPressed: () => setState(() => ...)),
));
```
Copy a value into a `final` before the SnackBar if UNDO needs it later: by the
time UNDO is tapped, the field may have changed.

## Printing, in a Flutter file
```dart
debugPrint('Tapped!');   // not print() — that also runs in a released app
```

## Gotchas
- Changed a variable but the screen didn't update? You forgot `setState`.
- `onPressed: doThing()` fires immediately — drop the `()`.
- Controller created in `build`? Move it to a State field, and `dispose()` it.
- Text field forgetting what you typed? Same bug — the controller is in `build`.
- A number that's wrong but doesn't crash? Check your units. 65 kg at 1.75 m is 21.2.
