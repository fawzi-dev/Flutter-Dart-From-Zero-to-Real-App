// Starter for the keys playground (lesson 10.5 P2).
//
// A throwaway project, like the waiting playground: it exists only to show
// what a key is. Three names, and a bin in the app bar that removes whoever
// is first. Nothing here is new.
//
// TODO(10.5 P2): a row that remembers its own tick -- and watch it go wrong.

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
      home: PeopleScreen(),
    );
  }
}

class PeopleScreen extends StatefulWidget {
  const PeopleScreen({super.key});

  @override
  State<PeopleScreen> createState() => _PeopleScreenState();
}

class _PeopleScreenState extends State<PeopleScreen> {
  final names = ['Sara', 'Peshawa', 'Nour'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keys'),
        actions: [
          // Removes whoever is first in the list (10.5 P1's removeAt).
          IconButton(
            onPressed: () => setState(() => names.removeAt(0)),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return ListTile(title: Text(names[index]));
        },
      ),
    );
  }
}
