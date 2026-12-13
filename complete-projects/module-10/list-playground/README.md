# List playground — Module 10

The learning project for Module 10. A few tiny screens and nothing else.

Every list idea that needs a clean screen to be seen on is shown here first:
what a `ListView` is and how it differs from a `Column`, the properties that
change its shape, `ListView.builder` and the rows it never builds,
`.separated` and `Divider`, the "unbounded height" error,
and then `ListTile` — its slots, its sizes, its colours and its selected row.
One idea per screen, nothing on it that you have to read past. The last two
screens belong to the optional *Going further* lessons (10.13): scroll physics,
the keyboard, a `ScrollController`, and two speed settings.

The contacts app in `../contacts/` starts where the main path of this project
stops, at 10.3, when a `Contact` class goes behind the tiles. The shopping list
in the 10.10 challenge uses all of it.

```
Learn it here  →  practise it here  →  apply it in a real app.
```

## Running it

```sh
flutter run
```

`lib/main.dart` is the finished state. To go back to any lesson, copy a file
out of `steps/` over `lib/main.dart` — see `steps/README.md` for what each one
covers and the beats for the video it belongs to.

## What is deliberately not here

No theme, no packages, no navigation, no models. Every screen lists the same
thirty names, so nobody has to read the data to follow the lesson. Each video
adds one screen below the last and points `home:` at it, so the older screens
stay in the file as they were left. If something in this project is hard to
explain in one sentence, it is a bug.
