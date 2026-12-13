# Challenge 2 — Fix the Bugs (Flutter app edition)

Six bugs from the exact territory you just learned: callbacks, `setState`, `Navigator.pop`, `ListView`, forms, and keys. Lesson 10.12 P1 covers bugs 1–3; 10.12 P2 covers bugs 4–6. For each one:
1. name the symptom,
2. explain the real cause,
3. write the smallest honest fix.

Not every bug is a red squiggle. Some are layout complaints, some are logic bugs, and some only appear when a human taps the screen. That's the point.

### Bug 1 — The button calls itself too early
```dart
FloatingActionButton.extended(
  onPressed: openAddScreen(),
  icon: const Icon(Icons.add),
  label: const Text('Add item'),
)
```

### Bug 2 — The data changed, the UI did not
```dart
void toggleItem(GroceryItem item) {
  item.bought = !item.bought;
}
```

### Bug 3 — The user pressed back
```dart
Future<void> openAddScreen() async {
  final newItem = await Navigator.push<GroceryItem>(
    context,
    MaterialPageRoute(builder: (context) => const AddItemScreen()),
  );

  setState(() => items.add(newItem));
}
```

### Bug 4 — The list has no height
```dart
body: Column(
  children: [
    ProgressHeader(done: boughtCount, total: items.length),
    ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) => ListTile(title: Text(items[index].name)),
    ),
  ],
),
```

### Bug 5 — The keyboard ate the screen
```dart
body: Padding(
  padding: const EdgeInsets.all(16),
  child: Column(
    children: [
      TextField(controller: nameController),
      const SizedBox(height: 16),
      TextField(controller: noteController, maxLines: 4),
      const SizedBox(height: 24),
      ElevatedButton(
        onPressed: save,
        child: const Text('Save'),
      ),
    ],
  ),
),
```

### Bug 6 — The wrong name tag
```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    final item = items[index];
    return Dismissible(
      key: ValueKey(index),
      onDismissed: (_) => setState(() => items.remove(item)),
      child: GroceryTile(item: item, onToggle: () {}),
    );
  },
),
```
Swiping the **last** row works. Swiping a row in the **middle** does not.

## Hint ladder
- Bug 1 is the same bug as `sayHello` vs `sayHello()` in Module 3 and `onPressed` in 9.1 P2.
- Bug 2 is not a Dart bug. It's a Flutter rebuild bug.
- Bug 3 is the null-safety interaction bug from lesson 10.8 P4.
- Bug 4 is 8.5 colliding with 10.1 P7.
- Bug 5 only shows up on a real device or a small emulator when the keyboard opens.
- Bug 6 is lesson 10.5 P3's rule (and 10.12 P2's demo). Read the red error's first line — and remember it has two possible causes.

Write your answers before opening the solution. One sentence per bug is enough if the sentence is precise.

**Difficulty:** Level 2 — Independent. You get the requirements, not the steps. Stuck? The gated hints are the Level 1 (Guided) path; the bonus/extension is Level 3.
