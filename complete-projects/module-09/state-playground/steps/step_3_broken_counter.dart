// End of lesson 9.2 -- "The Problem: Why Won't the Screen Change?".
//
// BROKEN ON PURPOSE. This is the file as the video leaves it: the terminal
// counts up, the screen stays at 0. Do not fix it here -- 9.3 Part 1 does.
//
// ON CAMERA, in this order:
//   1. Below ButtonScreen, a new screen: CounterScreen. int count = 0 INSIDE
//      build, a Text showing it, a button that does count++ and prints.
//   2. home: CounterScreen(). Save. It shows 0.
//   3. Tap. Nothing. Tap again, more times than feels comfortable.
//   4. NOW the terminal: count is now 1, 2, 3. The variable is fine.
//   5. The diagnosis, both halves: nothing asks build to run again, and count
//      lives inside build, so a rebuild would reset it anyway.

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
      home: CounterScreen(),
    );
  }
}

class ButtonScreen extends StatelessWidget {
  const ButtonScreen({super.key});

  void handleTap() {
    debugPrint('Tapped!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons')),
      body: Center(
        child: ElevatedButton(
          onPressed: handleTap,
          child: const Text('Tap me'),
        ),
      ),
    );
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Inside build: made fresh, at zero, every time build runs.
    int count = 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Reads count ONCE, when build runs. Not a live link.
            Text('$count', style: const TextStyle(fontSize: 64)),
            ElevatedButton(
              onPressed: () {
                count++;
                debugPrint('count is now $count');
              },
              child: const Text('Add one'),
            ),
          ],
        ),
      ),
    );
  }
}
