// End of lesson 9.1 Part 1 -- "Your First Button".
//
// One screen, one button. The only idea: the code inside onPressed waits for
// a finger.
//
// ON CAMERA, in this order:
//   1. Replace the SizedBox in the Center with an ElevatedButton that has
//      only child:. Save. Read the error out loud: onPressed is required.
//   2. onPressed: () {}. Save, tap. It ripples. Nothing happens.
//   3. debugPrint('Tapped!') inside the braces. Hot restart and point at the
//      terminal: empty. Tap three times: three lines.
//   4. Type print for a second, show the squiggle, back to debugPrint.
//   5. onPressed: null. Save: grey, ignores taps. Put the function back.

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
      home: ButtonScreen(),
    );
  }
}

class ButtonScreen extends StatelessWidget {
  const ButtonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons')),
      body: Center(
        child: ElevatedButton(
          // What it DOES. Kept, and run every time a finger arrives.
          onPressed: () {
            debugPrint('Tapped!');
          },
          // What it SHOWS.
          child: const Text('Tap me'),
        ),
      ),
    );
  }
}
