// End of lesson 10.1 P2 -- "A List on Its Side".
//
// ON CAMERA, in order:
//   A new ShapeScreen; home: ShapeScreen().
//   scrollDirection: Axis.horizontal with 140-wide amber cards: the cards are
//   as tall as the screen. SizedBox(height: 120) fixes it.
//   Along the scroll you decide; across it, the list does.
//   Put it back to vertical with Axis.vertical written out.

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
      home: ShapeScreen(),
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

// 10.1 P2 -- A list on its side. scrollDirection was tried as
// Axis.horizontal (cards as tall as the screen, then a SizedBox of 120) and
// set back; the default is written out so you can see where it lives.
class ShapeScreen extends StatelessWidget {
  const ShapeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView(
        scrollDirection: Axis.vertical, // the default; try Axis.horizontal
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
