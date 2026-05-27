import 'package:coin_calc/controller/quiz/game_play_quiz_controller.dart';
import 'package:get/get.dart';

class GamePlayQuizBindingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GameplayQuizController>(() => GameplayQuizController());
  }
}

