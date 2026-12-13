// Starter for the contacts app (lesson 10.3 P1).
//
// This is your TileScreen from the list playground, moved into its own app,
// renamed ContactsScreen, and already a StatefulWidget (9.3) because 10.3 P2
// changes data on screen. Nothing here is new.
//
// TODO(10.3 P1): a Contact class, and a List<Contact> instead of names.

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
      title: 'Contacts',
      home: ContactsScreen(),
    );
  }
}

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final names = ['Sara Ahmed', 'Peshawa Karim', 'Nour Hassan'];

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
            subtitle: const Text('Mobile'), // the wall: one fact per row
          );
        },
      ),
    );
  }
}
