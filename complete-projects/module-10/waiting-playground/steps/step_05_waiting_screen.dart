// End of lesson 10.7 P5 -- "Waiting Without Freezing".
//
// ON CAMERA, in order:
//   Convert to StatefulWidget (9.3). String status, int chats.
//   order()'s two debugPrints become status lines: setState before the await
//   (Waiting...), setState after (Ready). The kitchen keeps its prints.
//   Tap Order, then tap Chat while it waits: the count goes up. Why it
//   works is Module 14; today, that it works.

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
      home: OrderScreen(),
    );
  }
}

/// A pretend kitchen, written the way real waiting code is written: async,
/// an await inside, and a plain String at the end. The caller still gets a
/// `Future<String>` straight away -- async wraps the return in a buzzer.
Future<String> cookOrder() async {
  debugPrint('Kitchen: started');
  await Future.delayed(const Duration(seconds: 2)); // the oven: a pure wait
  debugPrint('Kitchen: done');
  return 'Falafel wrap'; // a plain String; the caller receives Future<String>
}

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  String status = 'Nothing ordered yet';
  int chats = 0;

  Future<void> order() async {
    setState(() => status = 'Waiting for the buzzer...');
    final food = await cookOrder();
    // While that line waits, the rest of the app keeps working: tap Chat.
    setState(() => status = 'Ready: $food');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Waiting')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(status, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 24),
            FilledButton(onPressed: order, child: const Text('Order')),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => setState(() => chats++),
              child: Text('Chat ($chats)'),
            ),
          ],
        ),
      ),
    );
  }
}
