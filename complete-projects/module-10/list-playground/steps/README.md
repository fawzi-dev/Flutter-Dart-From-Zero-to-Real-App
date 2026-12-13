# The playground, stage by stage

Each file is `lib/main.dart` exactly as it stood at the **end** of one video.
Drop one into `lib/` and run it to see where the lesson finished, or diff two
to see what the lesson actually changed. Every file is self-contained and
imports nothing but Material.

## How the file grows

Each video adds **one screen** below the last one and points `home:` at it
(10.1 P3 changes `ShapeScreen` instead, and 10.13 P2–P3 change `ScrollScreen`).
The older screens stay in the file, untouched, so the file is always what you
would have if you typed along. Every screen lists the same thirty `names`.

| Screen | Added in | What it is for |
|---|---|---|
| `ListViewScreen` | 10.1 P1 | Thirty names: a Column that overflows, then one `ListView`. The amber first row shows every row is as wide as the list. |
| `ShapeScreen` | 10.1 P2–P3 | `scrollDirection` (P2), then `reverse` and `padding` (P3), tried one at a time on the same list. |
| `BuilderScreen` | 10.1 P4 | A thousand numbers, and a `debugPrint` in `itemBuilder` that proves only 19 are built. |
| `SeparatedScreen` | 10.1 P5 | `ListView.separated` with a `Divider` between the names. |
| `TitleAboveScreen` | 10.1 P7 | A title, a horizontal strip and a list in one `Column`: `SizedBox` and `Expanded`, the two answers to "how tall?". |
| `TileScreen` | 10.2 P1 | `ListTile` with all five parts: `leading`, `title`, `subtitle`, `trailing`, `onTap`. |
| `TileSizesScreen` | 10.2 P2 | One labelled tile per size-and-spacing property, under the default, to compare on one screen. |
| `TileCardScreen` | 10.2 P3 | `tileColor` + a rounded `shape` + a `SizedBox` gap: rows become cards. |
| `TileStateScreen` | 10.2 P4 | `selected` from an `int? selectedIndex`, a disabled row, and a long press. Ends on "one fact per row". |
| `ScrollScreen` | 10.13 P1–P3 | *Going further:* physics (tried, removed), a search field that closes when you scroll, and a back-to-top arrow driven by a `ScrollController`. |
| `SpeedScreen` | 10.13 P4 | *Going further:* the cache buffer (tried, removed) and `itemExtent: 60`. |

## The steps

| File | Lesson | What changes |
|---|---|---|
| `step_01_column_that_scrolls.dart` | 10.1 P1 | The empty screen in the starter becomes a scrolling list of thirty names |
| `step_02_a_list_on_its_side.dart` | 10.1 P2 | `ShapeScreen`, with `scrollDirection: Axis.vertical` written out |
| `step_03_reverse_and_padding.dart` | 10.1 P3 | `ShapeScreen` gains `reverse: false` and the list's own `padding` |
| `step_04_builder.dart` | 10.1 P4 | `BuilderScreen`: 1000 numbers, 19 built |
| `step_05_separated.dart` | 10.1 P5 | `SeparatedScreen`, `Divider(indent: 16)` |
| `step_06_unbounded_height.dart` | 10.1 P7 | `TitleAboveScreen`: title, strip, `Expanded` list |
| `step_07_list_tile.dart` | 10.2 P1 | `TileScreen` with a `CircleAvatar` initial |
| `step_08_tile_sizes.dart` | 10.2 P2 | `TileSizesScreen` and a small `Label` widget |
| `step_09_tile_cards.dart` | 10.2 P3 | `TileCardScreen` |
| `step_10_tile_state.dart` | 10.2 P4 | `TileStateScreen`, stateful for `selectedIndex` |
| `step_11_physics.dart` | 10.13 P1 | `ScrollScreen`, plain (physics tried and taken out) |
| `step_12_keyboard.dart` | 10.13 P2 | `ScrollScreen` with a search field and `keyboardDismissBehavior` |
| `step_13_scroll_controller.dart` | 10.13 P3 | `ScrollScreen` converted to stateful for the controller |
| `step_14_speed.dart` | 10.13 P4 | `SpeedScreen` |

**10.1 P6 ("Which list, when?") has no step file** — it is a decision video
and changes no code.

`lib/main.dart` is the same file as `step_15`, so the project always runs.

The contacts app starts at 10.3 in `../contacts/`. 10.6's navigation drill (and
10.8 P5's dialog) is its own small app in `../navigation-drill/`.

## How each video runs

The beats for every video are in the header comment of its own step file, in
recording order. Open the file, read the header, record down the list. Code the
video types and then takes back out (the horizontal strip in P2, `reverse` in
P3, `physics` in 10.13 P1, the cache setting in 10.13 P4) is written into the
header, so you never have to work it out from the finished file.

The shape is the same every time: **explain the idea on slides → open this
project → add one screen or change one line → save → say what changed.**

## The mistakes are the lessons

Several videos make a mistake on purpose. None of the broken versions is saved
as a file, because each one is one line away from the step it belongs to:

| Video | The mistake, made on camera | What you see |
|---|---|---|
| 10.1 P1 | Thirty names in a `Column` | Yellow-and-black stripes: `A RenderFlex overflowed by 972 pixels on the bottom.` |
| 10.1 P2 | A horizontal list with no height | Every card is as tall as the screen |
| 10.1 P4 | `ListView.builder` with no `itemCount` | A red box after the last name; `RangeError (length): Invalid value: Not in inclusive range 0..29: 30` |
| 10.1 P7 | A `ListView` in a `Column`, no `Expanded` | The title and nothing under it; `Vertical viewport was given unbounded height.` in the terminal |
| 10.1 P7 | `shrinkWrap: true` with thirty names | `A RenderFlex overflowed by 1502 pixels on the bottom.` |
| 10.2 P2 | `isThreeLine: true` with no `subtitle` | On a `const` tile, a red underline in the editor; otherwise the assertion `isThreeLine != true \|\| subtitle != null` |
| 10.13 P4 | `itemExtent: 30` | The numbers disappear: 16 + 16 padding leaves no room |

## Why step 4 matters more than the others

`step_04_builder.dart` is the most useful file in this folder. Run it and
watch the terminal: nineteen `built row` lines, not a thousand. Scroll slowly
and they arrive one by one. Then swap `ListView.builder` back to a plain
`ListView` with `.map()` and run it again — a thousand lines before you touch
the screen. **Seeing that count beats being told about it.**
