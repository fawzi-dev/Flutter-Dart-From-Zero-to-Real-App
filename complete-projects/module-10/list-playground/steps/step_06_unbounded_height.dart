// End of lesson 10.1 P7 -- "Unbounded Height".
//
// ON CAMERA, in order:
//   (10.1 P6, which list when, changes no code.)
//   A new TitleAboveScreen: a title above the list in a Column. Red wall:
//   'Vertical viewport was given unbounded height.' Fix with Expanded.
//   P2's strip in a SizedBox(height: 120) between them.
//   shrinkWrap: true tried with five names, then thirty; then Expanded back.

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
      home: TitleAboveScreen(),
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
