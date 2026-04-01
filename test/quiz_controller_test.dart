import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/data/question_bank.dart';
import 'package:quiz_app/logic/quiz_controller.dart';

void main() {
  group('QuizController tests', () {
    test('initial values are correct', () {
      final controller = QuizController(questions: sampleQuestions);

      expect(controller.currentIndex, 0);
      expect(controller.totalQuestions, sampleQuestions.length);
      expect(controller.score, 0);
      expect(controller.answeredCount, 0);
      expect(controller.allQuestionsAnswered, false);
      expect(controller.isFirstQuestion, true);
      expect(controller.isLastQuestion, false);
    });

    test('answerCurrentQuestion stores answer correctly', () {
      final controller = QuizController(questions: sampleQuestions);

      controller.answerCurrentQuestion('Mars');

      expect(
        controller.getSelectedAnswer(controller.currentQuestion.id),
        'Mars',
      );
      expect(controller.answeredCount, 1);
    });

    test('score is calculated correctly', () {
      final controller = QuizController(
        questions: sampleQuestions.take(2).toList(),
      );

      controller.answerCurrentQuestion('Mars');
      controller.goToNextQuestion();
      controller.answerCurrentQuestion('Egyptians');

      expect(controller.score, 2);
      expect(controller.answeredCount, 2);
      expect(controller.allQuestionsAnswered, true);
    });

    test('goToNextQuestion works correctly', () {
      final controller = QuizController(questions: sampleQuestions);

      final moved = controller.goToNextQuestion();

      expect(moved, true);
      expect(controller.currentIndex, 1);
      expect(controller.isFirstQuestion, false);
    });

    test('goToPreviousQuestion works correctly', () {
      final controller = QuizController(questions: sampleQuestions);

      controller.goToNextQuestion();
      final movedBack = controller.goToPreviousQuestion();

      expect(movedBack, true);
      expect(controller.currentIndex, 0);
      expect(controller.isFirstQuestion, true);
    });

    test('reset clears all answers and returns to first question', () {
      final controller = QuizController(questions: sampleQuestions);

      controller.answerCurrentQuestion('Mars');
      controller.goToNextQuestion();
      controller.answerCurrentQuestion('Egyptians');

      expect(controller.answeredCount, 2);
      expect(controller.currentIndex, 1);

      controller.reset();

      expect(controller.currentIndex, 0);
      expect(controller.score, 0);
      expect(controller.answeredCount, 0);
      expect(controller.allQuestionsAnswered, false);
      expect(controller.getSelectedAnswer(sampleQuestions.first.id), null);
    });
  });
}