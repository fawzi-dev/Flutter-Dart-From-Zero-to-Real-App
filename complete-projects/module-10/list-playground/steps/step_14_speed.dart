// End of lesson 10.13 P4 -- "Going Further: Two Speed Settings".
//
// ON CAMERA, in order:
//   A new SpeedScreen: P4's thousand numbers with the debugPrint.
//   ScrollCacheExtent.pixels(0): fifteen lines. Take it out (cacheExtent is
//   deprecated). itemExtent: 60, then 30 (text vanishes), then 60 again.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SpeedScreen(),
    );
  }
}

// Thirty people. Every screen in this playground lists them.
const names = [
  'Sara Ahmed',
  'Payam Rezaei',
  'Nour Hassan',
  'Omar Khalil',
  'Dina Saleh',
  'Aram Karim',
  'Hana Aziz',
  'Dara Jalal',
  'Lana Faraj',
  'Karwan Ali',
  'Shilan Omar',
  'Rebin Hama',
  'Zhilwan Kamal',
  'Avan Rauf',
  'Bryar Salih',
  'Chiman Najat',
  'Diyar Hussein',
  'Esra Mahmood',
  'Farhad Qadir',
  'Gona Rashid',
  'Hiwa Sabir',
  'Jwan Taha',
  'Kale Yousif',
  'Lavin Zana',
  'Mardin Ahmed',
  'Nazdar Bakr',
  'Osman Dler',
  'Paiman Ezat',
  'Rozh Fatah',
  'Sivan Gharib',
];

// 10.1 P1 -- A ListView is a Column that scrolls.
// This was a Column first (five names fit; thirty overflow), then
// SingleChildScrollView + Column, then one ListView doing both jobs.
// The first row is amber to show that every row is as wide as the list.
class ListViewScreen extends StatelessWidget {
  const ListViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView(
        children: names.map((name) {
          return Container(
            color: name == names.first ? Colors.amber : null,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(name, style: const TextStyle(fontSize: 20)),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// 10.1 P2 and P3 -- Direction, then order and padding.
// scrollDirection (P2) and reverse (P3) were tried and set back; they are
// the defaults below. The padding stays, because it belongs inside the list.
class ShapeScreen extends StatelessWidget {
  const ShapeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView(
        scrollDirection: Axis.vertical, // the default; try Axis.horizontal
        reverse: false, // the default; try true
        padding: const EdgeInsets.all(16), // inside the window, not around it
        children: names.map((name) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text(name, style: const TextStyle(fontSize: 20)),
          );
        }).toList(),
      ),
    );
  }
}

// 10.1 P4 -- ListView.builder builds what is on screen, and no more.
// Watch the terminal: about nineteen lines, not a thousand. Scroll slowly and
// new lines arrive as rows come into view.
class BuilderScreen extends StatelessWidget {
  const BuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final numbers = <int>[];
    for (var i = 1; i <= 1000; i++) {
      numbers.add(i);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.builder(
        itemCount: numbers.length, // the count, not the last index
        itemBuilder: (context, index) {
          debugPrint('built row ${numbers[index]}');
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Row ${numbers[index]}',
              style: const TextStyle(fontSize: 20),
            ),
          );
        },
      ),
    );
  }
}

// 10.1 P5 -- ListView.separated: .builder plus what goes between two rows.
// Thirty names, twenty-nine dividers.
class SeparatedScreen extends StatelessWidget {
  const SeparatedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.separated(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text(names[index], style: const TextStyle(fontSize: 20)),
          );
        },
        // height is the room, thickness is the line.
        separatorBuilder: (context, index) => const Divider(indent: 16),
      ),
    );
  }
}

// 10.1 P7 -- A list inside a Column has to be told how tall it is.
// Without an answer: "Vertical viewport was given unbounded height."
// Two answers: exactly this tall (SizedBox), or all that is left (Expanded).
class TitleAboveScreen extends StatelessWidget {
  const TitleAboveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('My Contacts', style: TextStyle(fontSize: 24)),
          ),
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: names.map((name) {
                return Container(
                  width: 140,
                  margin: const EdgeInsets.all(8),
                  color: Colors.amber,
                  child: Center(child: Text(name)),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: names.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    names[index],
                    style: const TextStyle(fontSize: 20),
                  ),
                );
              },
              separatorBuilder: (context, index) => const Divider(indent: 16),
            ),
          ),
        ],
      ),
    );
  }
}

// 10.2 P1 -- ListTile: the row somebody already designed.
// Built one slot per save: title, leading, subtitle, trailing, onTap.
class TileScreen extends StatelessWidget {
  const TileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(child: Text(names[index][0])),
            title: Text(names[index]),
            subtitle: const Text('Mobile'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => debugPrint('tapped ${names[index]}'),
          );
        },
      ),
    );
  }
}

// 10.2 P2 -- Size and spacing. One labelled tile per property, so every
// change sits under the default one and can be compared at a glance.
const address = 'Flat 4, Salim Street, Sulaymaniyah, near the old bazaar';

class TileSizesScreen extends StatelessWidget {
  const TileSizesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tile sizes')),
      body: ListView(
        children: const [
          // ---- group one: height
          Label('default -- 72'),
          ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sara Ahmed'),
            subtitle: Text('Mobile'),
            trailing: Icon(Icons.chevron_right),
          ),
          Label('long subtitle -- 80'),
          ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sara Ahmed'),
            subtitle: Text(address),
            trailing: Icon(Icons.chevron_right),
          ),
          Label('isThreeLine: true -- 88'),
          ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sara Ahmed'),
            subtitle: Text(address),
            trailing: Icon(Icons.chevron_right),
            isThreeLine: true,
          ),
          Label('dense: true -- 64'),
          ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sara Ahmed'),
            subtitle: Text('Mobile'),
            trailing: Icon(Icons.chevron_right),
            dense: true,
          ),
          Label('visualDensity: VisualDensity.compact -- 64'),
          ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sara Ahmed'),
            subtitle: Text('Mobile'),
            trailing: Icon(Icons.chevron_right),
            visualDensity: VisualDensity.compact,
          ),
          Label('minTileHeight: 80 -- 80'),
          ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sara Ahmed'),
            subtitle: Text('Mobile'),
            trailing: Icon(Icons.chevron_right),
            minTileHeight: 80,
          ),
          // ---- group two: space inside
          Label('contentPadding: horizontal 32'),
          ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sara Ahmed'),
            subtitle: Text('Mobile'),
            trailing: Icon(Icons.chevron_right),
            contentPadding: EdgeInsets.symmetric(horizontal: 32),
          ),
          Label('horizontalTitleGap: 32'),
          ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sara Ahmed'),
            subtitle: Text('Mobile'),
            trailing: Icon(Icons.chevron_right),
            horizontalTitleGap: 32,
          ),
          // ---- group three: position
          Label('titleAlignment: ListTileTitleAlignment.top'),
          ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sara Ahmed'),
            subtitle: Text(address),
            trailing: Icon(Icons.chevron_right),
            titleAlignment: ListTileTitleAlignment.top,
          ),
        ],
      ),
    );
  }
}

// The grey caption above each tile. Your own StatelessWidget, as in 7.8.
class Label extends StatelessWidget {
  const Label(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 16),
      child: Text(text, style: const TextStyle(color: Colors.grey)),
    );
  }
}

// 10.2 P3 -- Colour and shape. tileColor + a rounded shape + 10.1 P5's
// SizedBox separator turn plain rows into cards; the ripple stays inside the
// corners. iconColor and textColor were tried and taken out again.
class TileCardScreen extends StatelessWidget {
  const TileCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: names.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(child: Text(names[index][0])),
            title: Text(names[index]),
            subtitle: const Text('Mobile'),
            trailing: const Icon(Icons.chevron_right),
            tileColor: Colors.amber.shade100,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onTap: () {},
          );
        },
      ),
    );
  }
}

// 10.2 P4 -- Selection and touch. The tile does not remember it was tapped:
// selectedIndex does, and every row asks "is that me?".
class TileStateScreen extends StatefulWidget {
  const TileStateScreen({super.key});

  @override
  State<TileStateScreen> createState() => _TileStateScreenState();
}

class _TileStateScreenState extends State<TileStateScreen> {
  int? selectedIndex; // null: nothing chosen yet

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(child: Text(names[index][0])),
            title: Text(names[index]),
            // 'Mobile' for everyone: a List<String> has one fact per row.
            subtitle: const Text('Mobile'),
            trailing: const Icon(Icons.chevron_right),
            selected: index == selectedIndex,
            selectedTileColor: Colors.amber,
            enabled: index != 2, // the third row: grey, and ignores taps
            onTap: () => setState(() {
              selectedIndex = index;
            }),
            onLongPress: () => debugPrint('held ${names[index]}'),
          );
        },
      ),
    );
  }
}

// 10.13 P1-P3 (Going further) -- How it scrolls: physics (tried and taken
// out), the keyboard, and a remote control. Stateful since P3, because the
// ScrollController is created once and disposed once.
class ScrollScreen extends StatefulWidget {
  const ScrollScreen({super.key});

  @override
  State<ScrollScreen> createState() => _ScrollScreenState();
}

class _ScrollScreenState extends State<ScrollScreen> {
  final scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextField(
          decoration: InputDecoration(hintText: 'Search'),
        ),
        // actions: widgets at the right end of the AppBar.
        actions: [
          IconButton(
            onPressed: () => scrollController.jumpTo(0),
            icon: const Icon(Icons.arrow_upward),
          ),
        ],
      ),
      body: ListView(
        controller: scrollController,
        // Start scrolling and the keyboard closes. The default is manual.
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: names.map((name) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text(name, style: const TextStyle(fontSize: 20)),
          );
        }).toList(),
      ),
    );
  }
}

// 10.13 P4 (Going further) -- Two speed settings on a long .builder list.
// scrollCacheExtent: const ScrollCacheExtent.pixels(0) was tried (fifteen
// lines instead of nineteen) and taken out; the old name cacheExtent is
// deprecated. itemExtent stays: every row exactly 60 pixels, so Flutter never
// measures one. (itemExtent: 30 made the text vanish: 16 + 16 padding.)
class SpeedScreen extends StatelessWidget {
  const SpeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final numbers = <int>[];
    for (var i = 1; i <= 1000; i++) {
      numbers.add(i);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.builder(
        itemCount: numbers.length,
        itemExtent: 60, // use at most one of itemExtent, prototypeItem,
        //                 itemExtentBuilder
        itemBuilder: (context, index) {
          debugPrint('built row ${numbers[index]}');
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Row ${numbers[index]}',
              style: const TextStyle(fontSize: 20),
            ),
          );
        },
      ),
    );
  }
}
