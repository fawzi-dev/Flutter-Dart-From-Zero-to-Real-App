// Starter for the navigation drill (lesson 10.6 P1).
//
// A practice app with nothing in it, so the mechanics of moving between
// screens are all you see. The contacts app waits until 10.8.
//
// TODO(10.6 P1): ScreenA, ScreenB and ScreenC, and buttons that push them.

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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
    );
  }
}
