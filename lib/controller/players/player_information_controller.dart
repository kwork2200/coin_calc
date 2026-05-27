import 'package:get/get.dart';

import '../../models/player_model.dart';

class PlayerInformationController extends GetxController {
  late final PlayerModel player;

  final RxSet<String> expandedSections = <String>{}.obs;

  @override
  void onInit() {
    player = Get.arguments as PlayerModel;
    super.onInit();
  }

  void toggleSection(String key) {
    if (expandedSections.contains(key)) {
      expandedSections.remove(key);
    } else {
      expandedSections.add(key);
    }
  }

}

