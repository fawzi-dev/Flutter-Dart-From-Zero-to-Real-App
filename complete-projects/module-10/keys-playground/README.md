# Keys playground — Module 10

The concept project for keys, like the waiting playground is for `Future`: one
small screen that exists only to show **what a key is**, before 10.5 P4 needs
one on a `Dismissible`.

| Lesson | What it shows |
|--------|---------------|
| 10.5 P2 · what a key is, and `super.key` | A `TickRow` remembers its own tick. Tick Sara, delete her, and Peshawa is ticked: Flutter matched the rows to their States by seat. `super.key` is the slot every widget has for a name tag. |
| 10.5 P3 · when the list moves: `ValueKey` | `ValueKey(index)` is still the seat: Peshawa is still ticked. `ValueKey(name)` is the person: the tick leaves with Sara. |

Then 10.5 P4 applies it: a `Dismissible` remembers it was swiped, so it asks
for a key, and the contact is the tag.

```sh
flutter run
```

`steps/` has one runnable snapshot per video; `test/keys_test.dart` checks
every claim (no key, the index, the name).
