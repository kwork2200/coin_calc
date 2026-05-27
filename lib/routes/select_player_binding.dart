import 'package:get/get.dart';

import '../controller/teams/select_player_controller.dart';

class SelectPlayerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SelectPlayerController>(() => SelectPlayerController());
  }
}

