import 'package:get/get.dart';

import '../controller/teams/teams_controller.dart';

class TeamsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeamsController>(() => TeamsController());
  }
}

