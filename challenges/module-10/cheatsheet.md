# Cheat Sheet — Lists & Navigation (Module 10)

## Which list? (10.1 P6)
1. Many rows of the same kind? **No** → `SingleChildScrollView` + `Column`.
2. Rows from data, many, or growing? **No** → `ListView(children: [...])`.
3. Something between the rows? **No** → `ListView.builder`. **Yes** → `ListView.separated`.

## ListView.builder (only builds what's near the screen)
```dart
ListView.builder(
  itemCount: items.length,              // always set it
  itemBuilder: (context, index) {
    final item = items[index];
    return ListTile(title: Text(item.name), onTap: () {});
  },
)
```

## Lines or gaps between rows
```dart
ListView.separated(
  itemCount: items.length,
  itemBuilder: (context, index) => ...,
  separatorBuilder: (context, index) => const Divider(indent: 16),
  // or: const SizedBox(height: 8)
)
```
`Divider`: **`height` is the room, `thickness` is the line.**

## A list inside a Column
```dart
Column(children: [
  const Text('Title'),
  SizedBox(height: 120, child: ListView(scrollDirection: Axis.horizontal, ...)),
  Expanded(child: ListView.builder(...)),   // all the height that is left
])
```
"Vertical viewport was given unbounded height" → wrap the list in `Expanded`.

## Sorting with a comparator (bonus, 10.11 P7)
```dart
items.sort();                            // error: Dart can't order a GroceryItem
items.sort((a, b) {                      // you tell it: which of these two goes first?
  if (a.bought == b.bought) return 0;    // 0: they tie
  return a.bought ? 1 : -1;              // positive: b first · negative: a first
});
```

## ListTile
```dart
ListTile(
  leading: CircleAvatar(child: Text(item.initial)),
  title: Text(item.name),
  subtitle: Text(item.phone),
  trailing: const Icon(Icons.chevron_right),
  onTap: () {},
  // a card: tileColor + shape, and a SizedBox(height: 8) separator
  tileColor: Colors.amber.shade100,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  selected: index == selectedIndex,      // the State remembers, not the tile
)
```
Heights 56 / 72 / 88 · padding 16 left, 24 right · gap 16.

## Adding: text → object → list → setState (10.4 P2)
```dart
void addContact() {
  final name = nameController.text.trim();
  if (name.isEmpty) return;                            // guard clause
  setState(() => contacts.add(Contact(name: name, phone: '')));
  nameController.clear();
}
```

## Swipe to delete, with undo
```dart
Dismissible(
  key: ValueKey(item),                    // the ITEM, never the index
  direction: DismissDirection.endToStart,
  background: Container(color: Colors.red),
  onDismissed: (_) => deleteItem(item),   // you must remove it from the list
  child: MyTile(item: item),
)

void deleteItem(Item item) {
  final at = items.indexOf(item);
  setState(() => items.remove(item));
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text('${item.name} removed'),
    action: SnackBarAction(
      label: 'UNDO',
      onPressed: () => setState(() => items.insert(at, item)),
    ),
  ));
}
```

## Navigation (a stack of cards)
```dart
Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailScreen()));
Navigator.pop(context);
Navigator.pushReplacement(context, MaterialPageRoute(builder: ...)); // no way back
```
- **Forward:** through the screen's constructor — `DetailScreen(item: item)`.
- **Back:** `Navigator.pop(context, newItem)`.

## Waiting for an answer: `Future`, `async`, `await` (10.7, applied in 10.8 P3)
```dart
Future<void> openAddScreen() async {
  final newItem = await Navigator.push<Item>(
    context, MaterialPageRoute(builder: (context) => const AddScreen()));
  if (newItem == null) return;          // the user pressed back
  setState(() => items.add(newItem));
}
```
`Future` = an answer that comes later · `await` = wait for it without freezing ·
`async` = this method waits, so `void` becomes `Future<void>`. (How it works: Module 14.)

Your own waiting function (10.7 P3): return the plain value; the caller gets a `Future` of it.
```dart
Future<String> cookOrder() async {
  await Future.delayed(const Duration(seconds: 2));   // a pure wait
  return 'Falafel wrap';                               // the caller gets Future<String>
}
```
**`await` pauses the function it is written in. Nothing else** (10.7 P4). A bare
`cookOrder();` with no `await` lets the caller carry straight on, and nothing warns you.

## Dialogs (10.8 P5)
```dart
final sure = await showDialog<bool>(
  context: context,
  builder: (context) => AlertDialog(
    title: const Text('Sign out?'),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
      TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Sign out')),
    ],
  ),
);
if (sure ?? false) { ... }   // a tap outside returns null: no answer means no
```

## Derived state — never store, never stale
```dart
final done = items.where((i) => i.bought).length;   // recomputed every build
Text('Contacts (${contacts.length})')
items.sort((a, b) => a.bought == b.bought ? 0 : (a.bought ? 1 : -1));
```

## Project structure (when a file earns its place)
```
lib/
  main.dart              // app setup + the first screen, ~20 lines
  app_colors.dart        // shared -> its own file
  models/grocery_item.dart
  screens/list_screen.dart, add_item_screen.dart
  widgets/grocery_tile.dart
```
Imports are relative to the file: `import '../models/contact.dart';` — `..` means up one folder.

## Gotchas
- `ListView` inside a `Column` with no height → wrap the list in `Expanded`.
- "A dismissed Dismissible widget is still part of the tree" → either `onDismissed` didn't remove the item, or the key is the index.
- `Navigator.push` from the widget that builds `MaterialApp` → "context that does not include a Navigator". Call it from inside a screen.
- The keyboard opens and the form overflows → wrap the form in a `SingleChildScrollView`, and test with the keyboard open.
- Sharing state between distant screens hurts → that ache is prop drilling; Module 13 fixes it.

## Every other ListView property (leave the defaults)
| Property | What it does |
|---|---|
| `scrollDirection`, `reverse`, `padding` | which way, which end, space inside the window (10.1 P2–P3) |
| `clipBehavior` | rows are cut at the window's edge (`Clip.hardEdge`) |
| `physics` | how the ends feel: Bouncing, Clamping, NeverScrollable, AlwaysScrollable (10.13 P1) |
| `keyboardDismissBehavior` | `onDrag` closes the keyboard when you scroll (10.13 P2) |
| `controller` | a `ScrollController`: read `offset`, `jumpTo(0)` (10.13 P3) |
| `scrollCacheExtent` | spare band around the window, 250 px; `cacheExtent` is deprecated (10.13 P4) |
| `itemExtent`, `prototypeItem`, `itemExtentBuilder` | fixed row heights — use at most one (10.13 P4) |
| `shrinkWrap` | as tall as its rows; builds every row (10.1 P7) |
| `primary`, `restorationId`, `dragStartBehavior`, `hitTestBehavior`, `addAutomaticKeepAlives`, `addRepaintBoundaries`, `addSemanticIndexes`, `semanticChildCount` | already set correctly |

## Every other ListTile property (leave the defaults)
`isThreeLine`, `dense`, `visualDensity`, `minTileHeight`, `contentPadding`,
`horizontalTitleGap`, `minLeadingWidth`, `minVerticalPadding`, `titleAlignment`
(size and spacing, 10.2 P2) · `iconColor`, `textColor`, the three text styles
(10.2 P3) · `selectedColor`, `selectedTileColor`, `enabled`, `onLongPress`,
`splashColor`, `hoverColor`, `focusColor` (10.2 P4) · `enableFeedback`, `style`,
`mouseCursor`, `focusNode`, `autofocus`, `onFocusChange`, `statesController`.
