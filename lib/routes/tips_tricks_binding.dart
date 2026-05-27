import 'package:get/get.dart';

import '../controller/tips_tricks/tips_tricks_controller.dart';

class TipsTricksBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<TipsTricksController>()) {
      Get.lazyPut<TipsTricksController>(() => TipsTricksController());
    }
  }
}
