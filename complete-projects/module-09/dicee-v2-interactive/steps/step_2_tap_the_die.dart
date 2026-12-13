// Lesson 9.4, step 2 of 3 -- "Tap the Die Itself".
//
// Anything can be a button. DieFace can't know what a tap should do, so it
// takes the job from outside: a VoidCallback, handed down by the page.
//
// ON CAMERA, in this order:
//   1. Tap a die: nothing. People try it first, so make it work.
//   2. DieFace can't know what rolling is -- only the page does. A parameter
//      can hold a VALUE (int value) or a FUNCTION: final VoidCallback onTap.
//   3. Read VoidCallback in two halves. void: gives nothing back, like every
//      void function since Module 3. Callback: handed over now, called back
//      later, when a finger arrives.
//   4. Wrap the die's Container in a GestureDetector(onTap: onTap) (9.1 P3).
//   5. The page hands it over bare: onTap: rollDice. Tap a die: both roll.
//      The function goes down, the tap comes back up.

import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// The palette. The felt of the table, top to bottom, and the whites on it.
const kFeltDark = Color(0xFF0D47A1);
const kFeltLight = Color(0xFF1E88E5);
const kSubtitle = Colors.white70;
const kDiePad = Color(0x1FFFFFFF);
const kButtonFill = Colors.white24;
const kButtonText = Colors.white38;
// The spacing scale. Four numbers, reused everywhere.
const kGapS = 8.0;
const kGapM = 16.0;
const kGapL = 24.0;
const kGapXL = 40.0;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DiceePage(),
    );
  }
}

class DiceePage extends StatefulWidget {
  const DiceePage({super.key});

  @override
  State<DiceePage> createState() => _DiceePageState();
}

class _DiceePageState extends State<DiceePage> {
  // The data that changes lives in the State.
  int leftDie = 1;
  int rightDie = 1;

  // Change the data inside setState, and build runs again.
  void rollDice() {
    setState(() {
      leftDie = Random().nextInt(6) + 1;
      rightDie = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              kFeltDark,
              kFeltLight,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              children: [
                Text(
                  "DICE",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  "Tap ROLL to play",
                  style: TextStyle(color: kSubtitle),
                ),

                Spacer(),

                Row(
                  children: [
                    Expanded(
                      child: DieFace(value: leftDie, onTap: rollDice),
                    ),
                    Expanded(
                      child: DieFace(
                        value: rightDie,
                        onTap: rollDice,
                      ),
                    ),
                  ],
                ),

                Spacer(),

                // The Container that only LOOKED like a button becomes a
                // real one. rollDice, not rollDice(): hand it over.
                ElevatedButton.icon(
                  onPressed: rollDice,
                  icon: Icon(Icons.casino),
                  label: Text("ROLL"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: kFeltDark,
                    padding: EdgeInsets.symmetric(horizontal: 44, vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    textStyle: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DieFace extends StatelessWidget {
  const DieFace({super.key, required this.value, required this.onTap});

  final int value;
  // The die doesn't know what rolling is. It calls what it was handed.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(kGapM),
        padding: EdgeInsets.all(kGapM),
        decoration: BoxDecoration(
          color: kDiePad,
          borderRadius: BorderRadius.circular(
            24,
          ),
        ),
        child: Image.asset('assets/dice-$value.png'), // assets/dice-2.png
      ),
    );
  }
}
