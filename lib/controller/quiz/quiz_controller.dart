import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';

class QuizController extends GetxController {
  void onCoinsQuizTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.coinsQuiz);
  }
  void onGameplayQuizTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.gamePlayQuiz);

  }
  void onPlayerQuizTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.playerQuiz);


  }
  Future<void> openRemoteUrl() async {
    final url = RemoteConfigService().appUrl;

    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
