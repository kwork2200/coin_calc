import 'package:get/get.dart';

import '../controller/teams/saved_team_detail_controller.dart';

class SavedTeamDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SavedTeamDetailController>(() => SavedTeamDetailController());
  }
}

