import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const QuizTestingApp());
}

class QuizTestingApp extends StatelessWidget {
  const QuizTestingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: const HomeScreen(),
    );
  }
}