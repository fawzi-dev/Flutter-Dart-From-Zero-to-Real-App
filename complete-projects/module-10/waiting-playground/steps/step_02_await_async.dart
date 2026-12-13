// End of lesson 10.7 P2 -- "await and async: Collecting the Answer".
//
// ON CAMERA, in order:
//   await cookOrder() inside a plain method: 'The await expression can only
//   be used in an async function.' Add async; void becomes Future<void>.
//   onPressed: order -- no brackets. Two seconds later: got: Falafel wrap.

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

/// A pretend kitchen: every order takes two seconds. Future.delayed is Dart's
/// built-in stand-in for anything slow -- a server, a file, a person filling in
/// a form. The function hands back a `Future<String>` straight away: the
/// buzzer, not the food.
Future<String> cookOrder() {
  return Future.delayed(const Duration(seconds: 2), () => 'Falafel wrap');
}

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  // async: this method contains waiting, so it hands back a Future<void>.
  Future<void> order() async {
    final food = await cookOrder(); // wait here for the buzzer, then collect
    debugPrint('got: $food'); // two seconds later: got: Falafel wrap
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Waiting')),
      body: Center(
        child: FilledButton(onPressed: order, child: const Text('Order')),
      ),
    );
  }
}
