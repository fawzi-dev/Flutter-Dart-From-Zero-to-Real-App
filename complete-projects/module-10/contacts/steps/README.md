# Steps — Module 10, the contacts app

Thirteen single-file snapshots, then the folder split.

| File | End of | What it adds |
|---|---|---|
| `step_01_class.dart` | **10.3 P1** | a `Contact` class, a `List<Contact>`, all four `ListTile` slots from one object |
| `step_02_star.dart` | **10.3 P2** | the star becomes an `IconButton`; a favourite's name is bold |
| `step_03_field.dart` | **10.4 P1** | a text field and an Add button above the list (the button only prints) |
| `step_04_add.dart` | **10.4 P2** | `addContact`: text → object → list → setState, and `onSubmitted` |
| `step_05_empty.dart` | **10.4 P3** | an `_EmptyState`, chosen *inside* the `Expanded` so the field stays |
| `step_06_count.dart` | **10.4 P4** | `Contacts (${contacts.length})` — derived state |
| `step_07_delete_button.dart` | **10.5 P1** | a delete button beside the star |
| `step_08_swipe.dart` | **10.5 P4** | `Dismissible`, keyed by the contact |
| `step_09_undo.dart` | **10.5 P6** | undo through a SnackBar, back at the same position |
| `step_10_detail.dart` | **10.8 P1** | `ContactDetailScreen`, data forward through the constructor |
| `step_11_add_screen.dart` | **10.8 P2** | `AddContactScreen` pops a `Contact`; the FAB pushes it — and nothing arrives |
| `step_12_await.dart` | **10.8 P3** | `await Navigator.push<Contact>`, printing what came back |
| `step_13_null_check.dart` | **10.8 P4** | the null check: both exits handled |
| `lib/` (the folders) | **10.9 P1–P2** | the same code, filed, with a `ContactTile` that owns nothing |

**No snapshot for 10.5 P5** (the swipe is a request): the video empties
`onDismissed` and puts the removal back, so the code it ends on is `step_08`.
**10.5 P2–P3** (keys) happen in the keys playground, `../../keys-playground/`. **10.6 and 10.8 P5** happen in the navigation drill,
`../../navigation-drill/`.

10.1 and 10.2 are not in this project: they are the list playground,
`../../list-playground/`, with a snapshot of their own per video. This app
starts from `starter-projects/module-10/contacts/` at 10.3 P1.

Every snapshot is one runnable file, because that is genuinely what the app
was until 10.9. Watch the line count: 76 at the start, 292 at the end. Nothing
in step 13 is wrong — it is just all in one place, which is the entire argument
of 10.9.

## Why there is no snapshot for the split

`step_13_null_check.dart` is the app the morning of 10.9 P1, and `lib/` is the
app the evening of 10.9 P2. **10.9 moves code, it does not change it** — so do
the split yourself, from step 13, and only then open `lib/` to compare. A
finished multi-file snapshot in this folder would just be the answer sheet.

## The bugs worth reproducing

All of these are in the scripts as deliberate demonstrations (verified on
Flutter 3.44.7). Break them on purpose in your own copy:

1. **No `Expanded` on the list** in `step_03_field.dart` → "Vertical viewport
   was given unbounded height."
2. **An empty `onDismissed`** (10.5 P5) in `step_08_swipe.dart`: swipe, then tap a star →
   "A dismissed Dismissible widget is still part of the tree."
3. **`ValueKey(index)`** (10.12 P2; the rule is 10.5 P3) in `step_08_swipe.dart`: deleting the last row works;
   deleting a middle row throws the same message as bug 2.
4. **The missing null check** in `step_13_null_check.dart`: delete the guard and
   the editor underlines the `add` — "The argument type 'Contact?' can't be
   assigned to the parameter type 'Contact'."

## What `main.dart` should look like at the end

Twenty-odd lines: app setup, and the first screen. Nothing else. When a stranger
opens your project, that file tells them where to start.
