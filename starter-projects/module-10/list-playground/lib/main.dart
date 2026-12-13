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

// Five people for now. 10.1 P1 pastes in twenty-five more.
const names = [
  'Sara Ahmed',
  'Payam Rezaei',
  'Nour Hassan',
  'Omar Khalil',
  'Dina Saleh',
];

// Ready for 10.1 P1: paste these 25 into `names` when the lesson says so.
//   'Aram Karim',
//   'Hana Aziz',
//   'Dara Jalal',
//   'Lana Faraj',
//   'Karwan Ali',
//   'Shilan Omar',
//   'Rebin Hama',
//   'Zhilwan Kamal',
//   'Avan Rauf',
//   'Bryar Salih',
//   'Chiman Najat',
//   'Diyar Hussein',
//   'Esra Mahmood',
//   'Farhad Qadir',
//   'Gona Rashid',
//   'Hiwa Sabir',
//   'Jwan Taha',
//   'Kale Yousif',
//   'Lavin Zana',
//   'Mardin Ahmed',
//   'Nazdar Bakr',
//   'Osman Dler',
//   'Paiman Ezat',
//   'Rozh Fatah',
//   'Sivan Gharib',

class ListViewScreen extends StatelessWidget {
  const ListViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
    );
  }
}
