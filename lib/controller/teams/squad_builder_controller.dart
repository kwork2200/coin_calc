import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/formation_model.dart';
import '../../models/player_model.dart';
import '../../models/saved_team_model.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';
import '../../services/saved_teams_storage.dart';

class SquadBuilderController extends GetxController {
  final SavedTeamsStorage _storage = SavedTeamsStorage();

  late final FormationModel formation;

  final TextEditingController teamNameController = TextEditingController();
  final RxMap<String, PlayerModel> selectedBySpot = <String, PlayerModel>{}.obs;

  @override
  void onInit() {
    formation = Get.arguments as FormationModel;
    super.onInit();
  }

  Future<void> onSpotTap(FormationSpot spot) async {
    final url = RemoteConfigService.instance.appUrl;

    final uri = Uri.parse(url);

    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
    final result = await Get.toNamed(
      AppRoutes.selectPlayer,
      arguments: <String, dynamic>{
        'spotId': spot.id,
        'selectedPlayer': selectedBySpot[spot.id],
      },
    );

    if (result is PlayerModel) {
      selectedBySpot[spot.id] = result;
    }
  }

  Future<void> onSaveTap() async {
    final name = teamNameController.text.trim();
    if (name.isEmpty) {
      Get.snackbar('Squad Builder', 'Enter team name');
      return;
    }

    final allSelected = formation.spots.every((s) => selectedBySpot.containsKey(s.id));
    if (!allSelected) {
      Get.snackbar('Squad Builder', 'Select all players');
      return;
    }

    final playersBySpotId = <String, String>{};
    selectedBySpot.forEach((k, v) => playersBySpotId[k] = v.name);

    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final team = SavedTeamModel(
      id: id,
      name: name,
      formationName: formation.name,
      playersBySpotId: playersBySpotId,
    );

    final teams = _storage.readTeams().toList(growable: true);
    teams.add(team);
    await _storage.writeTeams(teams);
    Get.snackbar('Saved Teams', 'Team saved');
  }

  @override
  void onClose() {
    teamNameController.dispose();
    super.onClose();
  }
}
