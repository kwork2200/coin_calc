import 'package:coin_calc/controller/quiz/game_play_quiz_controller.dart';
import 'package:coin_calc/controller/quiz/player_quiz_controller.dart';
import 'package:get/get.dart';

class PlayerQuizBindingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlayerQuizController>(() => PlayerQuizController());
  }
}

