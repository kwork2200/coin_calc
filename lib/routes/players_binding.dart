import 'package:get/get.dart';

import '../controller/players/players_controller.dart';

class PlayersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlayersController>(() => PlayersController());
  }
}
