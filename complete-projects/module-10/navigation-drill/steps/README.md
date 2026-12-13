# Steps — the navigation drill

| File | End of | What it adds |
|---|---|---|
| `step_01_stack.dart` | **10.6 P1** | `HomeScreen`, `ScreenA`, `ScreenB`, `ScreenC`; push and pop |
| `step_02_replacement.dart` | **10.6 P2** | `SplashScreen` as `home:`, leaving with `pushReplacement` |
| `step_03_dialog.dart` | **10.8 P5** | `HomeScreen` becomes stateful and confirms Sign out with a dialog |

**No snapshot for 10.6 P3** (the `context` error): it is caused in a scratch
copy of `MyApp` and put back, so the code it ends on is `step_02`.

`lib/main.dart` is the same file as `step_03`.

## The mistakes worth reproducing

1. `push` instead of `pushReplacement` from the splash screen: back lands on the
   splash.
2. `Navigator.push` with `MyApp`'s own `context` →
   *"Navigator operation requested with a context that does not include a
   Navigator."* Fix: navigate from inside a screen.
3. `if (sure)` instead of `if (sure ?? false)`: the editor refuses — a
   `bool?` can be null, and a tap outside the dialog makes it null.
