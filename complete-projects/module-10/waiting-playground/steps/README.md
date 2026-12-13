# Steps — the waiting playground

| File | End of | What it adds |
|---|---|---|
| `step_01_future.dart` | **10.7 P1** | `cookOrder()` with `Future.delayed`; the Order button prints the `Future` |
| `step_02_await_async.dart` | **10.7 P2** | `Future<void> order() async` with `await cookOrder()` |
| `step_03_own_function.dart` | **10.7 P3** | `cookOrder()` rewritten as your own `async` function: `await Future.delayed(...)`, then `return 'Falafel wrap'` |
| `step_04_who_waits.dart` | **10.7 P4** | `debugPrint`s in the kitchen and in `order()`, to predict the order the lines come out in |
| `step_05_waiting_screen.dart` | **10.7 P5** | stateful: `order()`'s prints become a status line, set before and after the `await`, and a Chat counter |

`lib/main.dart` is the same file as `step_05`.

**No snapshot for 10.7 P4's experiment.** The video swaps the `await` line for a
bare `cookOrder();` and puts it back, so the code it ends on is `step_04`.

## The mistakes worth reproducing (verified on Flutter 3.44.7)

1. `String food = cookOrder();` → *A value of type 'Future<String>' can't be
   assigned to a variable of type 'String'.*
2. `final order = cookOrder(); debugPrint('$order');` → prints
   *Instance of 'Future<String>'* -- no error, just the buzzer.
3. `await` in a method without `async` → *The await expression can only be used
   in an async function.*
4. `String cookOrder() async` → *Functions marked 'async' must have a return
   type which is a supertype of 'Future'.*
5. No `await` before `Future.delayed` inside `cookOrder()` → no error, and the
   wrap arrives at once: the kitchen didn't wait for its own oven.
6. A bare `cookOrder();` in `order()` → no error, and *Reading the menu* prints
   before *Kitchen: done*: nobody collects the wrap.
