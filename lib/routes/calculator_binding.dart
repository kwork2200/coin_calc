import 'package:get/get.dart';

import '../controller/calculator/calculator_controller.dart';

class CalculatorBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<CalculatorController>()) {
      Get.lazyPut<CalculatorController>(() => CalculatorController());
    }
  }
}
