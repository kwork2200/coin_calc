import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/saved_team_model.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';
import '../../services/saved_teams_storage.dart';

class SavedTeamsController extends GetxController {
  final SavedTeamsStorage _storage = SavedTeamsStorage();

  final RxList<SavedTeamModel> teams = <SavedTeamModel>[].obs;

  @override
  void onInit() {
    _reload();
    super.onInit();
  }

  void _reload() {
    teams.assignAll(_storage.readTeams());
  }

  void onOpenTeam(SavedTeamModel team) async {
    final url = RemoteConfigService.instance.appUrl;

    final uri = Uri.parse(url);

    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
    await Get.toNamed(AppRoutes.savedTeamDetail, arguments: team);
    _reload();
  }

  Future<void> onDeleteTeam(SavedTeamModel team) async {
    final next = teams.where((t) => t.id != team.id).toList(growable: false);
    await _storage.writeTeams(next);
    teams.assignAll(next);
    Get.snackbar('Saved Teams', 'Team deleted');
  }
}

