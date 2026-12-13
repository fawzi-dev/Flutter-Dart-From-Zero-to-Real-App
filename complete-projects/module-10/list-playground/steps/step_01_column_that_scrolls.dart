// End of lesson 10.1 P1 -- "A Column That Scrolls".
//
// ON CAMERA, in order:
//   Starter: five names and an empty ListViewScreen. Put them in a Column with
//   names.map(...).toList() (4.5). The left edges do not line up.
//   Paste the other 25 names: stripes. 8.5's question: share, scroll, shrink?
//   Wrap in SingleChildScrollView, then replace both with one ListView.
//   The window over the strip: the viewport.
//   Paint the first row amber in both versions: every row is as wide as the list.
//   Type `main` inside ListView: no alignment properties.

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
      home: ListViewScreen(),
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
