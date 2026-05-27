import '../models/quiz_question_model.dart';

class GameplayQuizData {
  static const List<QuizQuestionModel> questions = [
    QuizQuestionModel(
      question: 'Which formation is best for balanced attack and defense in most matches?',
      options: ['3-1-6', '2-2-6', '5-0-5', '4-3-3'],
      correctIndex: 3,
    ),
    QuizQuestionModel(
      question: 'What does "pressing high" mean in football tactics?',
      options: [
        'Defending deep in your own half',
        'Winning the ball back quickly in the opponent\'s half',
        'Playing long balls over the top',
        'Using offside trap frequently',
      ],
      correctIndex: 1,
    ),
    QuizQuestionModel(
      question: 'Which player role is primarily responsible for dictating the tempo of the game?',
      options: ['Striker', 'Central Midfielder', 'Goalkeeper', 'Right Back'],
      correctIndex: 1,
    ),
    QuizQuestionModel(
      question: 'In a 4-4-2 formation, how many players are in midfield?',
      options: ['2', '3', '4', '5'],
      correctIndex: 2,
    ),
    QuizQuestionModel(
      question: 'What is a "false 9" in modern football?',
      options: [
        'A defender who scores goals',
        'A striker who drops deep to create space',
        'A goalkeeper who plays as a sweeper',
        'A winger who plays as a central midfielder',
      ],
      correctIndex: 1,
    ),
    QuizQuestionModel(
      question: 'Which tactical approach focuses on fast counter-attacks after regaining possession?',
      options: ['Tiki-taka', 'Park the bus', 'Counter-attacking football', 'Gegenpressing'],
      correctIndex: 2,
    ),
    QuizQuestionModel(
      question: 'How many players are on the field for one team in a standard football match?',
      options: ['9', '10', '11', '12'],
      correctIndex: 2,
    ),
    QuizQuestionModel(
      question: 'Which skill is most important for a defensive midfielder?',
      options: ['Dribbling past defenders', 'Intercepting passes and breaking up play', 'Scoring from long range', 'Crossing from the wings'],
      correctIndex: 1,
    ),
    QuizQuestionModel(
      question: 'What does "overlapping run" mean?',
      options: [
        'A striker running back to defend',
        'A full-back running beyond the winger to create an extra option',
        'A midfielder swapping positions with a forward',
        'A goalkeeper coming out to clear the ball',
      ],
      correctIndex: 1,
    ),
    QuizQuestionModel(
      question: 'Which formation uses three central defenders?',
      options: ['4-3-3', '4-4-2', '3-5-2', '4-2-3-1'],
      correctIndex: 2,
    ),
  ];
}