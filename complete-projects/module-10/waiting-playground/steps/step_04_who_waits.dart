// End of lesson 10.7 P4 -- "Who Waits? Predict the Order".
//
// ON CAMERA, in order:
//   debugPrints in the kitchen (started, done) and in order() (Order placed).
//   Predict, then run: Order placed / Kitchen: started / Kitchen: done /
//   got: Falafel wrap.
//   The experiment: replace the await line with a bare cookOrder(); and
//   debugPrint('Reading the menu'). Predict, run: Order placed / Kitchen:
//   started / Reading the menu / Kitchen: done -- and nobody collects the wrap.
//   No squiggle anywhere. await pauses the function it is written in.
//   Put the await back: this file.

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

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  // async: this method contains waiting, so it hands back a Future<void>.
  // await pauses THIS method, and only this one. Take the await away and
  // order() carries straight on -- the wrap is cooked and nobody collects it.
  Future<void> order() async {
    debugPrint('Order placed');
    final food = await cookOrder(); // wait here for the buzzer, then collect
    debugPrint('got: $food');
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
