// End of lesson 9.1 Part 2 -- "Pass the Function, Don't Call It".
//
// The same button. The function inside onPressed moves out and gets a name,
// and the name is handed over bare. Lesson 3.6's recipe and meal, on a button.
//
// ON CAMERA, in this order:
//   1. Start from step 1: the anonymous function that prints. Tap it.
//   2. Pull the body out into a method, handleTap, on ButtonScreen.
//   3. onPressed: handleTap -- no parentheses. Save, tap: same as before.
//   4. Add the parentheses on purpose: onPressed: handleTap(). Save.
//      Symptom one, the editor: "This expression has a type of 'void' so its
//      value can't be used."
//      Symptom two, the terminal: 'Tapped!' printed with nobody tapping,
//      because the function ran during build.
//   5. Take the parentheses off. Bug journal: "it fired on its own -> check
//      for parentheses."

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

  void handleTap() {
    debugPrint('Tapped!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons')),
      body: Center(
        child: ElevatedButton(
          // The recipe, not the meal: no parentheses.
          onPressed: handleTap,
          child: const Text('Tap me'),
        ),
      ),
    );
  }
}
