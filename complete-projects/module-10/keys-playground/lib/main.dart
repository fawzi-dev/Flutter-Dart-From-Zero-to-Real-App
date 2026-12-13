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
          final name = names[index];
          // The tag says WHO this row is, not where it sits.
          return TickRow(key: ValueKey(name), name: name);
        },
      ),
    );
  }
}

/// A row that remembers something itself: its tick lives in its State, not in
/// the list. That is exactly the kind of widget a key is for.
class TickRow extends StatefulWidget {
  const TickRow({super.key, required this.name});

  final String name;

  @override
  State<TickRow> createState() => _TickRowState();
}

class _TickRowState extends State<TickRow> {
  bool ticked = false; // remembered here -- kept between rebuilds

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(widget.name), // widget: the TickRow this State belongs to
      value: ticked,
      onChanged: (v) => setState(() => ticked = v ?? false),
    );
  }
}
