import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../ads/interstitial_ad_manager.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';

class QuizController extends GetxController {
  Future<void> onCoinsQuizTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(AppRoutes.coinsQuiz);
  }

  Future<void> onGameplayQuizTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(AppRoutes.gamePlayQuiz);
  }

  Future<void> onPlayerQuizTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(AppRoutes.playerQuiz);
  }

  Future<void> openRemoteUrl() async {
    final url = RemoteConfigService.instance.appUrl;

    final uri = Uri.parse(url);

    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
  }
}
