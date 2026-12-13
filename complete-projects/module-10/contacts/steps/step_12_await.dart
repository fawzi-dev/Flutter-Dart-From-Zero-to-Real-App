// End of lesson 10.8 P3 -- "`await Navigator.push`: the Add Screen's Buzzer".
//
// ON CAMERA, in order:
//   Future<void> openAddScreen() async; await Navigator.push<Contact>.
//   debugPrint what came back: Save -> Instance of 'Contact'; back -> null.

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

  // push hands back a Future: an answer that comes later. await waits for it.
  Future<void> openAddScreen() async {
    final newContact = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(builder: (context) => const AddContactScreen()),
    );
    debugPrint('came back: $newContact'); // Save: the contact. Back: null.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Counted from the list in build: derived state, never stale.
      appBar: AppBar(title: Text('Contacts (${contacts.length})')),
      body: contacts.isEmpty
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
                              contacts.insert(at, removed); // back where it was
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
      floatingActionButton: FloatingActionButton(
        onPressed: openAddScreen,
        child: const Icon(Icons.add),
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
            'Tap + to add your first one',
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

/// Data travels BACKWARD through `Navigator.pop(context, value)`.
///
/// Notice what this screen does NOT have: the contacts list. It doesn't touch
/// it, doesn't know it exists. It builds one object and hands it back —
/// "here's what the user made, do with it what you like."
class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  String? nameError;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void save() {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      setState(() => nameError = 'A contact needs a name');
      return;
    }

    Navigator.pop(
      context,
      Contact(name: name, phone: phoneController.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New contact')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Name',
                errorText: nameError,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: save,
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
