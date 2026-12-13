# Navigation drill — Module 10 practice app

A tiny app with nothing in it but screens, so the mechanics of moving between
them are all you see. The contacts app waits for 10.8; the mechanics land here
first.

| Lesson | The drill gains |
|--------|-----------------|
| 10.6 P1 · a stack of cards | `HomeScreen` pushes `ScreenA` and `ScreenB`; A pushes `ScreenC`; B pops |
| 10.6 P2 · `pushReplacement` | a `SplashScreen` you cannot go back to |
| 10.6 P3 · the `context` error | nothing kept — caused in a scratch `MyApp`, read, and undone |
| 10.8 P5 · dialogs | `HomeScreen` asks "Sign out?" with `showDialog<bool>`, and `sure ?? false` |

```sh
flutter pub get
flutter run
```

`lib/main.dart` is the finished state; `steps/` has one runnable snapshot per
video (`steps/README.md`). `test/drill_test.dart` checks every claim the videos
make: the pile unwinds one card at a time, nothing sits under the splash screen,
and a dialog answers `true`, `false` or `null`.

## Scope

No models, no lists, no packages. If something here needs more than one
sentence to explain, it is in the wrong project.
