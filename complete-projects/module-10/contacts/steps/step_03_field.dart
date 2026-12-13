// End of lesson 10.4 P1 -- "A Text Field Above the List".
//
// ON CAMERA, in order:
//   A TextEditingController field, disposed (9.6 P2).
//   Body: Column -> Padding -> Row(Expanded TextField, FilledButton) + the list.
//   Planned mistake: no Expanded on the list -> 'unbounded height'. Fix it.
//   The button only debugPrints what was typed.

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

  final nameController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: () => debugPrint(nameController.text),
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          // A scrolling list in a Column needs a height: Expanded (10.1 P7).
          Expanded(
            child: ListView.builder(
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
          ),
        ],
      ),
    );
  }
}
