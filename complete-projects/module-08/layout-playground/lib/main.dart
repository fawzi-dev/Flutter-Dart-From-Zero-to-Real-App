// End of lesson 8.6 -- "Stack and Positioned".
//
// Row puts things beside each other. Column puts things under each other.
// Stack puts things ON each other, and that is the third and last one.
//
// ON CAMERA, in this order:
//   1. Put two cards in a Stack. The second one covers the first. Say it:
//      list order is back-to-front now, not left-to-right.
//   2. Replace the second with the FEW LEFT pill. It lands top left.
//   3. Wrap it in Positioned with top and right. Now it sits on the corner.
//   4. Change the numbers live. They are distances from the edges.
//   5. Take the Positioned off and show the pill jumping back.
//   6. Say the rule: Positioned only means anything inside a Stack.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// The palette. Five colours, named once, used everywhere.
const kSurface = Color(0xFFF4F1EC);
const kInk = Color(0xFF141220);
const kRed = Color(0xFFD8584A);
const kBlue = Color(0xFF4A7FB5);
const kGold = Color(0xFFE0A33E);

// The spacing scale. Three numbers, and no raw ones anywhere else.
const kGapS = 8.0;
const kGapM = 16.0;
const kGapL = 24.0;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PlaygroundScreen(),
    );
  }
}

class PlaygroundScreen extends StatelessWidget {
  const PlaygroundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSurface,
      appBar: AppBar(
        backgroundColor: kSurface,
        title: const Text('Stack & Positioned'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(kGapL),
        child: Center(
          child: Stack(
            children: [
              const ColorCard(
                title: 'Concert',
                color: kBlue,
                width: 260,
                height: 180,
              ),
              // Positioned only works inside a Stack. The numbers are
              // distances from the edges of the card behind it.
              Positioned(
                top: kGapM,
                right: kGapM,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kGapS,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: kRed,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'FEW LEFT',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================== THE COMPONENT ==
// One widget, reused for the whole module. A coloured box with a word in the
// middle of it. Give it a title and a colour -- that is the whole thing.
//
// Nothing below this line changes from lesson to lesson.

class ColorCard extends StatelessWidget {
  const ColorCard({
    super.key,
    required this.title,
    required this.color,
    this.width,
    this.height,
  });

  final String title;
  final Color color;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      // The two factors keep the card hugging its word when nothing is
      // forcing a size on it, and centre the word when something is.
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
