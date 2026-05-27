import 'package:get/get.dart';

import '../controller/teams/squad_builder_controller.dart';

class SquadBuilderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SquadBuilderController>(() => SquadBuilderController());
  }
}

