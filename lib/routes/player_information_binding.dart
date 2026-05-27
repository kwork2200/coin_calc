import 'package:get/get.dart';

import '../controller/players/player_information_controller.dart';

class PlayerInformationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlayerInformationController>(() => PlayerInformationController());
  }
}

