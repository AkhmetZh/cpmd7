import '../models/question.dart';

class QuizController {
  QuizController({required List<Question> questions})
      : _questions = questions,
        _selectedAnswers = <int, String>{};

  final List<Question> _questions;
  final Map<int, String> _selectedAnswers;
  int _currentIndex = 0;

  List<Question> get questions => List.unmodifiable(_questions);
  int get currentIndex => _currentIndex;
  int get totalQuestions => _questions.length;
  bool get isFirstQuestion => _currentIndex == 0;
  bool get isLastQuestion => _currentIndex == _questions.length - 1;
  Question get currentQuestion => _questions[_currentIndex];
  int get answeredCount => _selectedAnswers.length;

  String? getSelectedAnswer(int questionId) => _selectedAnswers[questionId];

  void answerCurrentQuestion(String answer) {
    _selectedAnswers[currentQuestion.id] = answer;
  }

  int get score {
    var total = 0;
    for (final question in _questions) {
      final answer = _selectedAnswers[question.id];
      if (answer != null && question.isCorrect(answer)) {
        total++;
      }
    }
    return total;
  }

  double get progress => (_currentIndex + 1) / _questions.length;

  bool goToNextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
      return true;
    }
    return false;
  }

  bool goToPreviousQuestion() {
    if (_currentIndex > 0) {
      _currentIndex--;
      return true;
    }
    return false;
  }

  bool get allQuestionsAnswered => _selectedAnswers.length == _questions.length;

  void reset() {
    _currentIndex = 0;
    _selectedAnswers.clear();
  }
}