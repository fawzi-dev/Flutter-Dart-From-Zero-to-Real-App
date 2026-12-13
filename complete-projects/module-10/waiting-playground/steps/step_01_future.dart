// End of lesson 10.7 P1 -- "A Value That Comes Later: Future".
//
// ON CAMERA, in order:
//   Order a falafel at a counter: you get a buzzer, not the food.
//   cookOrder() with Future.delayed: a Future<String> comes back at once.
//   Planned mistake: String food = cookOrder(); -- read the squiggle.
//   final order = cookOrder(); debugPrint: Instance of 'Future<String>'.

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Waiting')),
      body: Center(
        child: FilledButton(
          onPressed: () {
            final order = cookOrder();
            // Prints: Instance of 'Future<String>' -- the buzzer, not the food.
            debugPrint('got: $order');
          },
          child: const Text('Order'),
        ),
      ),
    );
  }
}
