import 'package:get/get.dart';

import '../controller/quiz/coins_quiz_controller.dart';

class CoinsQuizBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoinsQuizController>(() => CoinsQuizController());
  }
}

