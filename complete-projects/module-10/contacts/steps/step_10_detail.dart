// End of lesson 10.8 P1 -- "Forward, Through the Constructor".
//
// ON CAMERA, in order:
//   (10.6 P1-P3 are the navigation drill, a separate app.)
//   ContactDetailScreen(contact: contact): a final field, a required parameter.
//   The row's onTap, saved since 10.3 P2, pushes it. The star still only toggles.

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

  // text -> object -> list -> setState
  void addContact() {
    final name = nameController.text.trim(); // read, and trim
    if (name.isEmpty) return; // the guard clause
    setState(() {
      contacts.add(Contact(name: name, phone: 'no number yet'));
    });
    nameController.clear(); // outside setState, deliberately
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Counted from the list in build: derived state, never stale.
      appBar: AppBar(title: Text('Contacts (${contacts.length})')),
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
                    onSubmitted: (_) => addContact(),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(onPressed: addContact, child: const Text('Add')),
              ],
            ),
          ),
          // A scrolling list in a Column needs a height: Expanded (10.1 P7).
          Expanded(
            child: contacts.isEmpty
                ? const _EmptyState()
                : ListView.builder(
                    // .builder, even though the list is short: build the habit on the small one.
                    itemCount: contacts.length,
                    itemBuilder: (context, index) {
                      final contact = contacts[index];
                      return Dismissible(
                        // The CONTACT, never the index: keys identify the thing, not the place.
                        key: ValueKey(contact),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (direction) {
                          // Save what you are about to lose -- and where it was.
                          final removed = contact;
                          final at = contacts.indexOf(contact);

                          setState(() {
                            contacts.remove(contact);
                          });

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${removed.name} removed'),
                              action: SnackBarAction(
                                label: 'UNDO',
                                onPressed: () {
                                  setState(() {
                                    contacts.insert(
                                      at,
                                      removed,
                                    ); // back where it was
                                  });
                                },
                              ),
                            ),
                          );
                        },
                        child: ListTile(
                          leading: CircleAvatar(child: Text(contact.initial)),
                          title: Text(
                            contact.name,
                            style: TextStyle(
                              fontWeight: contact.favourite
                                  ? FontWeight.bold
                                  : null,
                              color: contact.favourite
                                  ? Colors.amber.shade900
                                  : null,
                            ),
                          ),
                          subtitle: Text(contact.phone),
                          trailing: IconButton(
                            onPressed: () => setState(() {
                              contact.favourite = !contact.favourite;
                            }),
                            icon: Icon(
                              contact.favourite
                                  ? Icons.star
                                  : Icons.star_border,
                              color: contact.favourite
                                  ? Colors.amber
                                  : Colors.grey,
                            ),
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ContactDetailScreen(contact: contact),
                              ),
                            );
                          },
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

/// A blank white screen looks broken. This looks intentional.
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.people_outline, size: 64, color: Colors.grey),
          SizedBox(height: 12),
          Text('No contacts yet', style: TextStyle(fontSize: 18)),
          SizedBox(height: 4),
          Text(
            'Add someone above to get started',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

/// Data travels FORWARD through the constructor. A screen is a widget, a
/// widget is a class, and classes take parameters — there is no special
/// mechanism here. Lesson 5.4's data-class recipe, unchanged.
class ContactDetailScreen extends StatelessWidget {
  const ContactDetailScreen({super.key, required this.contact});

  final Contact contact;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(contact.name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 44,
              child: Text(
                contact.initial,
                style: const TextStyle(fontSize: 34),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              contact.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              contact.phone,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
