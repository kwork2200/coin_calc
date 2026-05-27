import 'package:get/get.dart';

import '../../data/players_data.dart';
import '../../models/player_model.dart';

class SelectPlayerController extends GetxController {
  final List<PlayerModel> players = PlayersData.players;

  final RxString query = ''.obs;
  final RxString selectedName = ''.obs;

  @override
  void onInit() {
    final args = (Get.arguments as Map?) ?? const <String, dynamic>{};
    final selected = args['selectedPlayer'];
    if (selected is PlayerModel) {
      selectedName.value = selected.name;
    }
    super.onInit();
  }

  List<PlayerModel> get filteredPlayers {
    final q = query.value.trim().toLowerCase();
    if (q.isEmpty) return players;
    return players
        .where((p) => p.name.toLowerCase().contains(q))
        .toList(growable: false);
  }

  void onSearchChanged(String value) {
    query.value = value;
  }

  void onPlayerTap(PlayerModel player) {
    Get.back(result: player);
  }
}

