import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../ads/interstitial_ad_manager.dart';
import '../../data/players_data.dart';
import '../../models/player_model.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';

class PlayersController extends GetxController {
  final List<PlayerModel> players = PlayersData.players;

  Future<void> onPlayerTap(PlayerModel player) async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(AppRoutes.playerInformation, arguments: player);
  }

  void onQuizAdTap() {}
  Future<void> openRemoteUrl() async {
    // final url = RemoteConfigService.instance.appUrl;
    //
    // final uri = Uri.parse(url);
    //
    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
  }
}
