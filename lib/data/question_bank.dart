import 'package:flutter/material.dart';

import '../models/question.dart';

const List<Question> sampleQuestions = [
  Question(
    id: 1,
    category: 'Science',
    question: 'Which planet is known as the Red Planet?',
    options: ['Venus', 'Mars', 'Jupiter', 'Mercury'],
    correctAnswer: 'Mars',
    explanation: 'Mars looks red because of iron oxide.',
    icon: Icons.public,
    color: Colors.red,
  ),
  Question(
    id: 2,
    category: 'History',
    question: 'Who built pyramids?',
    options: ['Egyptians', 'Greeks', 'Romans', 'Chinese'],
    correctAnswer: 'Egyptians',
    explanation: 'Ancient Egyptians built pyramids.',
    icon: Icons.account_balance,
    color: Colors.brown,
  ),
  Question(
    id: 3,
    category: 'Geography',
    question: 'Largest ocean?',
    options: ['Atlantic', 'Pacific', 'Indian', 'Arctic'],
    correctAnswer: 'Pacific',
    explanation: 'Pacific is the biggest ocean.',
    icon: Icons.map,
    color: Colors.blue,
  ),
  Question(
    id: 4,
    category: 'Technology',
    question: 'CPU stands for?',
    options: [
      'Central Process Unit',
      'Central Processing Unit',
      'Computer Unit',
      'Main Processor',
    ],
    correctAnswer: 'Central Processing Unit',
    explanation: 'CPU is the brain of computer.',
    icon: Icons.memory,
    color: Colors.indigo,
  ),
];