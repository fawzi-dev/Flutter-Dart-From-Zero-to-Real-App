# Steps — the keys playground

| File | End of | What it adds |
|---|---|---|
| `step_01_no_key.dart` | **10.5 P2** | `TickRow`, a row that remembers its own tick; no key, so deleting Sara hands her tick to Peshawa |
| `step_02_value_key.dart` | **10.5 P3** | `key: ValueKey(name)`: the tick leaves with Sara |

`lib/main.dart` is the same file as `step_02`.

**10.5 P2 ends with the bug still there, on purpose:** what to write on the
tag is the next video.

## What to show on camera (verified on Flutter 3.44.7)

Hot restart before each try, so all three names are back and nothing is ticked.

| Key on `TickRow` | Tick Sara, tap the bin |
|---|---|
| none | Peshawa is now ticked |
| `ValueKey(index)` | Peshawa is now ticked (the seat number moved to him) |
| `ValueKey(name)` | nobody is ticked (the tick left with Sara) |

None of these is an error: the app runs, and shows the wrong row ticked.
