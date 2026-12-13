// End of lesson 10.6 P1 -- "Screens Are a Stack of Cards".
//
// ON CAMERA, in order:
//   Show the BMI app: Calculate, then system back -- it leaves the app.
//   ScreenA with its own Scaffold and AppBar; Navigator.push from Home.
//   The back arrow appears on its own; so does the system back gesture.
//   ScreenB's Go back = Navigator.pop. ScreenC from A: Home -> A -> C, back twice.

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
      home: HomeScreen(),
    );
  }
}

// 10.6 P1 -- Screens are a stack of cards. push puts one on, pop takes the
// top one off, and the back arrow is the same command.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenA()),
                );
              },
              child: const Text('Open A'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenB()),
                );
              },
              child: const Text('Open B'),
            ),
          ],
        ),
      ),
    );
  }
}

// Every screen has its own Scaffold and its own AppBar. When a screen was
// pushed, Flutter puts a back arrow in its AppBar for free.
class ScreenA extends StatelessWidget {
  const ScreenA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen A')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ScreenC()),
            );
          },
          child: const Text('Open C'),
        ),
      ),
    );
  }
}

class ScreenB extends StatelessWidget {
  const ScreenB({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen B')),
      body: Center(
        child: ElevatedButton(
          // The same command the back arrow runs.
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Go back'),
        ),
      ),
    );
  }
}

class ScreenC extends StatelessWidget {
  const ScreenC({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen C')),
      body: const Center(child: Text('Two cards on top of Home')),
    );
  }
}
