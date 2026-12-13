import 'package:flutter/material.dart';

import '../models/contact.dart';
import '../widgets/contact_tile.dart';
import 'add_contact_screen.dart';
import 'contact_detail_screen.dart';

/// The screen that owns the data. Every other screen is handed what it needs
/// and gives back what it made — the list lives here and nowhere else.
class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  // `final` means the variable can't point at a DIFFERENT list. The list's
  // contents change all day. Lesson 4.1, finally earning its keep.
  final contacts = [
    Contact(name: 'Sara Ahmed', phone: '0100 111 2233'),
    Contact(name: 'Peshawa Karim', phone: '0100 444 5566', favourite: true),
    Contact(name: 'Nour Hassan', phone: '0100 777 8899'),
  ];

  void openDetail(Contact contact) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ContactDetailScreen(contact: contact),
      ),
    );
  }

  void toggleFavourite(Contact contact) {
    // Change the data, ask for a rebuild, build reads the new data. The tile
    // is thrown away and rebuilt as you scroll — the truth was never in it.
    setState(() => contact.favourite = !contact.favourite);
  }

  void deleteContact(Contact contact) {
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
  }

  Future<void> openAddScreen() async {
    final newContact = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(builder: (context) => const AddContactScreen()),
    );

    // The user may have pressed BACK instead of Save, and then nothing was
    // popped. Both exits have to be handled — this guard is where most
    // add-screen crashes come from.
    if (newContact == null) return;

    setState(() => contacts.add(newContact));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Computed inside build, so it can never go stale.
      appBar: AppBar(title: Text('Contacts (${contacts.length})')),
      body: contacts.isEmpty
          ? const _EmptyState()
          : ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                return ContactTile(
                  contact: contact,
                  onTap: () => openDetail(contact),
                  onToggleFavourite: () => toggleFavourite(contact),
                  onDelete: () => deleteContact(contact),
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
