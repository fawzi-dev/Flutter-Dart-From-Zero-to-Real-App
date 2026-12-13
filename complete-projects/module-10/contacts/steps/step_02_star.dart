// End of lesson 10.3 P2 -- "A Star You Can Tap".
//
// ON CAMERA, in order:
//   The star becomes an IconButton: !contact.favourite inside setState.
//   A favourite's name: bold, Colors.amber.shade900; null = let the theme decide.
//   Scroll away and back: the star survived. The data survives; widgets are disposable.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// One person. Three facts -- which in Dart means a class (Module 5).
class Contact {
  final String name;
  final String phone;
  bool favourite;

  Contact({required this.name, required this.phone, this.favourite = false});

  /// The letter in the avatar: computed, not stored.
  String get initial => name.isEmpty ? '?' : name[0].toUpperCase();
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
  final contacts = [
    Contact(name: 'Sara Ahmed', phone: '0100 111 2233'),
    Contact(name: 'Peshawa Karim', phone: '0100 444 5566', favourite: true),
    Contact(name: 'Nour Hassan', phone: '0100 777 8899'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.builder(
        // .builder, even though the list is short: build the habit on the small one.
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: CircleAvatar(child: Text(contact.initial)),
            title: Text(
              contact.name,
              style: TextStyle(
                fontWeight: contact.favourite ? FontWeight.bold : null,
                color: contact.favourite ? Colors.amber.shade900 : null,
              ),
            ),
            subtitle: Text(contact.phone),
            trailing: IconButton(
              onPressed: () => setState(() {
                contact.favourite = !contact.favourite;
              }),
              icon: Icon(
                contact.favourite ? Icons.star : Icons.star_border,
                color: contact.favourite ? Colors.amber : Colors.grey,
              ),
            ),
          );
        },
      ),
    );
  }
}
