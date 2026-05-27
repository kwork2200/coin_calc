import 'package:get/get.dart';

import '../controller/beginner_guide/beginner_guide_controller.dart';

class BeginnerGuideBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BeginnerGuideController>(() => BeginnerGuideController());
  }
}
