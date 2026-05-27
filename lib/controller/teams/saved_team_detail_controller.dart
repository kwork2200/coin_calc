import 'package:get/get.dart';

import '../../data/formations_data.dart';
import '../../data/players_data.dart';
import '../../models/formation_model.dart';
import '../../models/player_model.dart';
import '../../models/saved_team_model.dart';
import '../../services/saved_teams_storage.dart';

class SavedTeamDetailController extends GetxController {
  final SavedTeamsStorage _storage = SavedTeamsStorage();

  late final SavedTeamModel team;
  late final FormationModel formation;
  late final Map<String, PlayerModel> playersBySpotId;

  @override
  void onInit() {
    team = Get.arguments as SavedTeamModel;
    formation = FormationsData.byName(team.formationName) ?? FormationsData.formations.first;
    playersBySpotId = _resolvePlayers(team.playersBySpotId);
    super.onInit();
  }

  Map<String, PlayerModel> _resolvePlayers(Map<String, String> bySpot) {
    final map = <String, PlayerModel>{};

    for (final e in bySpot.entries) {
      PlayerModel? found;
      for (final p in PlayersData.players) {
        if (p.name == e.value) {
          found = p;
          break;
        }
      }
      if (found != null) map[e.key] = found;
    }

    return map;
  }

  Future<void> deleteTeam() async {
    final all = _storage.readTeams();
    final next = all.where((t) => t.id != team.id).toList(growable: false);
    await _storage.writeTeams(next);
    Get.back(result: true);
    Get.snackbar('Saved Teams', 'Team deleted');
  }
}
