import 'package:get/get.dart';

import '../controller/teams/saved_teams_controller.dart';

class SavedTeamsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SavedTeamsController>(() => SavedTeamsController());
  }
}

