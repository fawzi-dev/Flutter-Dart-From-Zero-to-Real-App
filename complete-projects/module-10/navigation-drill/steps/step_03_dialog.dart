// End of lesson 10.8 P5 -- "Dialogs: A Small Screen That Answers".
//
// ON CAMERA, in order:
//   HomeScreen becomes stateful with bool signedIn, a status line and Sign out.
//   signOut(): await showDialog<bool>, an AlertDialog, Cancel pops false,
//   Sign out pops true. Only sign out when sure ?? false.
//   Try all three ways out: Cancel, Sign out, and a tap outside (null).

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
      home: SplashScreen(),
    );
  }
}

// 10.6 P2 -- pushReplacement swaps the top card instead of stacking on it.
// Press back on Home and there is nothing underneath: the app closes.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          },
          child: const Text('Start'),
        ),
      ),
    );
  }
}

// 10.6 P1 -- Screens are a stack of cards.
// 10.8 P5 -- A dialog is a small card on the same stack. showDialog pushes it,
// its buttons pop it with a value, and await waits for that value: true,
// false, or null (a tap outside, or system back). No answer means "no".
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool signedIn = true;

  Future<void> signOut() async {
    final sure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('You will need to sign in again.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );

    if (sure ?? false) {
      setState(() => signedIn = false);
    }
  }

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
            const SizedBox(height: 32),
            Text(signedIn ? 'Signed in as Sara' : 'Signed out'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: signedIn ? signOut : null,
              child: const Text('Sign out'),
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
