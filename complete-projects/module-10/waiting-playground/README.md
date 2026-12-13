# Waiting playground — Module 10

The concept project for lesson 10.7, like the list playground is for lists: one
small screen that exists only to show how an app **waits for an answer**.

| Lesson | What it shows |
|--------|---------------|
| 10.7 P1 · `Future` | `cookOrder()` hands back a `Future<String>` at once -- the buzzer, not the food. Printing it shows `Instance of 'Future<String>'`. |
| 10.7 P2 · `await` and `async` | `await cookOrder()` collects the food; the method must be `async`, so `void` becomes `Future<void>`. |
| 10.7 P3 · your own waiting function | `cookOrder()` becomes `async`: it awaits the oven and returns a plain String, and the caller still gets a `Future<String>`. |
| 10.7 P4 · who waits? | Predict the order of the prints: `await` pauses the method it is written in, and nothing else. Without it, nobody collects the wrap. |
| 10.7 P5 · waiting without freezing | A status line before and after the `await`, and a Chat button that still counts while the order is cooking. |

Then 10.8 applies all of it to the contacts app: `await Navigator.push<Contact>`.

```sh
flutter run
```

`steps/` has one runnable snapshot per video; `test/waiting_test.dart` checks
each claim. **Why** the app keeps working while one method waits (one worker,
the queue) is Module 14 -- this project only shows that it does.
