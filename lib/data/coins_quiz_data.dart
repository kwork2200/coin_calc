import '../models/quiz_question_model.dart';

class CoinsQuizData {
  static const List<QuizQuestionModel> questions = [
    QuizQuestionModel(
      question: 'Why should beginners avoid spending coins immediately after earning them?',
      options: ['Coins expire', 'Game resets', 'No reason', 'Better players come later'],
      correctIndex: 3,
    ),
    QuizQuestionModel(
      question: 'Why are limited-time events important for coin farming?',
      options: ['They are easy', 'They are short', 'They are fun', 'They give high rewards'],
      correctIndex: 3,
    ),
    QuizQuestionModel(
      question: 'What is the safest way to manage coins?',
      options: ['Spend everything', 'Save for featured packs', 'Ignore events', 'Use random packs'],
      correctIndex: 1,
    ),
  ];
}

  