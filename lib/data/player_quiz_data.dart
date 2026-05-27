import '../models/quiz_question_model.dart';

class PlayerQuizData {
  static const List<QuizQuestionModel> questions = [
    QuizQuestionModel(
      question: 'What is the main role of a striker in a football team during matches?',
      options: ['Defend goal', 'Control midfield', 'Pass only', 'Score goals'],
      correctIndex: 3,
    ),
    QuizQuestionModel(
      question: 'Which player wears the captain\'s armband in a football team?',
      options: [
        'The youngest player',
        'The designated team leader on the field',
        'Always the goalkeeper',
        'The highest paid player',
      ],
      correctIndex: 1,
    ),
    QuizQuestionModel(
      question: 'What is the primary duty of a goalkeeper?',
      options: [
        'Score free kicks',
        'Mark the opposing striker',
        'Prevent the ball from entering the goal',
        'Distribute long passes only',
      ],
      correctIndex: 2,
    ),
    QuizQuestionModel(
      question: 'Which position is known as the "playmaker" of the team?',
      options: ['Left winger', 'Central midfielder', 'Right back', 'Centre back'],
      correctIndex: 1,
    ),
    QuizQuestionModel(
      question: 'Who is responsible for organising the defensive line?',
      options: ['Striker', 'Attacking midfielder', 'Centre back / Sweeper', 'Right winger'],
      correctIndex: 2,
    ),
    QuizQuestionModel(
      question: 'What does a "box-to-box" midfielder do?',
      options: [
        'Only attacks',
        'Only defends',
        'Both attacks and defends across the whole pitch',
        'Stays near the corner flag',
      ],
      correctIndex: 2,
    ),
    QuizQuestionModel(
      question: 'Which player typically takes penalty kicks for a team?',
      options: [
        'The goalkeeper',
        'The designated penalty taker, usually a confident striker or midfielder',
        'Always the captain',
        'The last player to touch the ball',
      ],
      correctIndex: 1,
    ),
    QuizQuestionModel(
      question: 'What is the role of a full-back in modern football?',
      options: [
        'Only defend wide areas',
        'Score headers from corners',
        'Defend and also overlap to support attacks',
        'Stay in the centre circle',
      ],
      correctIndex: 2,
    ),
    QuizQuestionModel(
      question: 'Which position is responsible for winning aerial duels at set pieces?',
      options: ['Goalkeeper', 'Centre back', 'Winger', 'Defensive midfielder'],
      correctIndex: 1,
    ),
    QuizQuestionModel(
      question: 'What skill is most important for a winger?',
      options: [
        'Heading the ball',
        'Goalkeeping reflexes',
        'Speed and dribbling to beat defenders',
        'Tackling in the box',
      ],
      correctIndex: 2,
    ),
  ];
}