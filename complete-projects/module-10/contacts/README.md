# Contacts — the Module 10 instructor project

The app **Fawzi builds on camera**, one piece per video, across lessons
10.3 → 10.9 — seventeen short videos, six topics. It is also the module's worked
example of file structure, so the folders are part of the deliverable.

```
flutter pub get
flutter run
```

## What each video adds

| Lesson | The app gains |
|--------|---------------|
| 10.1–10.2 · ListView & ListTile | Nothing — taught in `../list-playground/`, one screen per video |
| 10.3 · Your own class (P1–P2) | Opens from `starter-projects/module-10/contacts/`. `Contact` class, all four slots from one object; the star becomes a button |
| 10.4 · Adding (P1–P4) | A field above the list, text → object → list → setState, the empty state, a derived count |
| 10.5 · Removing (P1–P4) | A delete button, swipe to delete, the `ValueKey(index)` bug, undo |
| 10.6 · Navigator (P1–P3) | Nothing — the three-screen drill is `../navigation-drill/` |
| 10.8 · Passing data (P1–P4) | Detail screen (forward, via constructor), add screen (back, via `pop`), `await`, the null check. P5 (dialogs) is in the drill |
| 10.9 · Organizing files (P1–P2) | `models/`, `screens/`, `widgets/`, a 20-line `main.dart`, a `ContactTile` that owns nothing |

`steps/` holds the app as one runnable file at thirteen points along the way,
and `steps/README.md` says which video each one belongs to.
`step_13_null_check.dart` is the file 10.9 splits — start there if you want to
do the split yourself.

## Why contacts and not a shopping list

**This used to be the shopping list.** The instructor built `GroceryItem`,
`models/grocery_item.dart` and `widgets/grocery_tile.dart` across five videos
— and then lesson 10.10 asked students to build the shopping list. They could
have copied the file.

Contacts exercises every mechanic the challenge needs and leaves the actual
challenge work undone: the shopping list still has to invent a quantity
stepper, a **derived** progress header, bought items that sink to the bottom,
and a shared `app_colors.dart`. That's a transfer exercise now, not a copy job.

## The four things worth pausing on

**`ValueKey(contact)`, never `ValueKey(index)`.** Keys are how Flutter tells
widgets apart between rebuilds. Keyed by index, deleting row two makes Flutter
think row three *became* row two — and the wrong row vanishes. This is the
single most common `Dismissible` bug in existence.

**The guard clause after `push`.** `Navigator.push<Contact>` returns
`Contact?` — nullable, because the user may have pressed back instead of Save.
`if (newContact == null) return;` is the whole fix, and its absence is where
nearly every student add-screen crashes. There's a test for it in `test/`.

**`ContactTile` owns nothing.** It's handed a contact and three callbacks. It
never calls `setState`, and it doesn't know a contacts list exists. It
displays, and it reports.

**The title is computed in `build`.** `Text('Contacts (${contacts.length})')`
can't go stale, because it's derived rather than maintained. Same idea the
challenge grades as "derived, not hand-maintained".

## Two taps, two jobs

Tapping the **row** opens the detail screen. Tapping the **star** toggles the
favourite. The star is its own `IconButton` so the two never fight — worth
demonstrating, because students who put `onTap` on the whole tile and an
`Icon` inside it get one behaviour and expect two.

## Scope

No packages, no network, no storage. Close the app and the contacts you added
are gone — that's Module 14.
