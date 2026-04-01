import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/main.dart';

void main() {
  testWidgets('app starts and shows home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const QuizTestingApp());

    expect(find.text('Quiz App'), findsOneWidget);
    expect(find.text('Welcome to Quiz App'), findsOneWidget);
    expect(find.byKey(const Key('start_quiz_button')), findsOneWidget);
  });

  testWidgets('user can start quiz and answer first question',
      (WidgetTester tester) async {
    await tester.pumpWidget(const QuizTestingApp());

    await tester.tap(find.byKey(const Key('start_quiz_button')));
    await tester.pumpAndSettle();

    expect(find.text('Quiz Time'), findsOneWidget);
    expect(find.byKey(const Key('question_text')), findsOneWidget);
    expect(find.text('Which planet is known as the Red Planet?'), findsOneWidget);

    await tester.tap(find.text('Mars'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('answer_feedback_text')), findsOneWidget);
    expect(find.textContaining('Correct'), findsOneWidget);
  });

  testWidgets('user can go to next question after selecting answer',
      (WidgetTester tester) async {
    await tester.pumpWidget(const QuizTestingApp());

    await tester.tap(find.byKey(const Key('start_quiz_button')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mars'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('next_question_button')));
    await tester.pumpAndSettle();

    expect(find.text('Who built pyramids?'), findsOneWidget);
  });

  testWidgets('finish quiz and show result screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const QuizTestingApp());

    await tester.tap(find.byKey(const Key('start_quiz_button')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mars'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('next_question_button')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Egyptians'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('next_question_button')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pacific'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('next_question_button')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Central Processing Unit'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('next_question_button')));
    await tester.pumpAndSettle();

    expect(find.text('Quiz Result'), findsOneWidget);
    expect(find.byKey(const Key('result_score_text')), findsOneWidget);
  });
}