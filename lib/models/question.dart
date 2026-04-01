import 'package:flutter/material.dart';

class Question {
  const Question({
    required this.id,
    required this.category,
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
    required this.icon,
    required this.color,
  });

  final int id;
  final String category;
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String explanation;
  final IconData icon;
  final Color color;

  bool isCorrect(String selectedAnswer) => selectedAnswer == correctAnswer;
}