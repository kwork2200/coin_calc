import 'package:get/get.dart';

import '../controller/beginner_guide/beginner_guide_controller.dart';

class BeginnerGuideTipsList extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<BeginnerGuideController>()) {
      Get.lazyPut<BeginnerGuideController>(() => BeginnerGuideController());
    }
  }
}

