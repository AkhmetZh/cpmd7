import 'package:flutter/material.dart';

import '../data/question_bank.dart';
import '../logic/quiz_controller.dart';
import '../screens/result_screen.dart';
import '../widgets/answer_option_tile.dart';
import '../widgets/topic_card.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final QuizController _controller;

  @override
  void initState() {
    super.initState();
    _controller = QuizController(questions: sampleQuestions);
  }

  void _restartQuiz() {
    setState(() {
      _controller.reset();
    });
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _goNext() {
    if (_controller.isLastQuestion) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ResultScreen(
            score: _controller.score,
            totalQuestions: _controller.totalQuestions,
            onRestart: _restartQuiz,
          ),
        ),
      );
      return;
    }

    setState(() {
      _controller.goToNextQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = _controller.currentQuestion;
    final selectedAnswer = _controller.getSelectedAnswer(question.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Time'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Question ${_controller.currentIndex + 1} of ${_controller.totalQuestions}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value: _controller.progress,
                              minHeight: 10,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Chip(
                        label: Text(question.category),
                        avatar: const Icon(Icons.category_outlined, size: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  TopicCard(
                    icon: question.icon,
                    color: question.color,
                    title: question.category,
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 14,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          question.question,
                          key: const Key('question_text'),
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 18),
                        for (final option in question.options)
                          AnswerOptionTile(
                            text: option,
                            isSelected: selectedAnswer == option,
                            onTap: () {
                              setState(() {
                                _controller.answerCurrentQuestion(option);
                              });
                            },
                          ),
                        const SizedBox(height: 10),
                        AnimatedOpacity(
                          opacity: selectedAnswer == null ? 0 : 1,
                          duration: const Duration(milliseconds: 200),
                          child: Text(
                            selectedAnswer == null
                                ? ''
                                : question.isCorrect(selectedAnswer)
                                    ? 'Correct - ${question.explanation}'
                                    : 'Selected answer saved - ${question.explanation}',
                            key: const Key('answer_feedback_text'),
                            style: TextStyle(
                              color: selectedAnswer == null
                                  ? Colors.transparent
                                  : question.isCorrect(selectedAnswer)
                                      ? Colors.green.shade700
                                      : Colors.orange.shade800,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _controller.isFirstQuestion
                              ? null
                              : () {
                                  setState(() {
                                    _controller.goToPreviousQuestion();
                                  });
                                },
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Previous'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          key: const Key('next_question_button'),
                          onPressed: selectedAnswer == null ? null : _goNext,
                          icon: Icon(
                            _controller.isLastQuestion
                                ? Icons.emoji_events
                                : Icons.arrow_forward,
                          ),
                          label: Text(
                            _controller.isLastQuestion
                                ? 'Finish Quiz'
                                : 'Next Question',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}