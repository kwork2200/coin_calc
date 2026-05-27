import 'dart:async';

import 'package:get/get.dart';

import '../../data/gameplay_quiz_data.dart';
import '../../models/quiz_question_model.dart';

class GameplayQuizController extends GetxController {
  final List<QuizQuestionModel> questions = GameplayQuizData.questions;

  final RxInt coins = 0.obs;
  final RxInt currentIndex = 0.obs;
  final RxInt selectedIndex = (-1).obs;
  final RxInt secondsLeft = 10.obs;

  Timer? _timer;

  QuizQuestionModel get currentQuestion => questions[currentIndex.value];

  double get progress {
    final v = secondsLeft.value / 10;
    if (v < 0) return 0;
    if (v > 1) return 1;
    return v;
  }

  @override
  void onInit() {
    _startQuestion();
    super.onInit();
  }

  void _startQuestion() {
    selectedIndex.value = -1;
    secondsLeft.value = 10;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      secondsLeft.value -= 1;
      if (secondsLeft.value <= 0) {
        t.cancel();
        if (selectedIndex.value == -1) {
          selectedIndex.value = -2;
        }
        Future.delayed(const Duration(milliseconds: 900), _nextOrFinish);
      }
    });
  }

  void onOptionTap(int index) {
    if (selectedIndex.value != -1) return;
    selectedIndex.value = index;
    _timer?.cancel();

    if (index == currentQuestion.correctIndex) {
      coins.value += 1;
    }

    Future.delayed(const Duration(milliseconds: 900), _nextOrFinish);
  }

  void _nextOrFinish() {
    if (currentIndex.value >= questions.length - 1) {
      Get.back();
      Get.snackbar('Gameplay Quiz', 'Completed! You earned ${coins.value} coins.');
      return;
    }
    currentIndex.value += 1;
    _startQuestion();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}