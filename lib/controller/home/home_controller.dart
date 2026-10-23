import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';

class HomeController extends GetxController {
  void onFreeCoinsRedeemTap() {
    openRemoteUrl();
  }

  void onQuizAdHorizontalTap() {
    openRemoteUrl();
  }

  Future<void> onBeginnerGuideTap() async {
    openRemoteUrl();
    Get.toNamed(AppRoutes.beginnerGuide);
  }

  void onTipsTricksTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.tipsTricks);
  }

  void onSpinWheelTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.spinWheel);
  }

  void onCalculatorTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.calculator);
  }

  void onPlayersTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.players);
  }

  void onQuizAdTap() {
    openRemoteUrl();
  }

  void onWinScratchTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.winScratch);
  }

  void onTeamsTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.teams);
  }

  void onQuizTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.quiz);
  }

  void onSettingsTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.setting);
  }

  Future<void> openRemoteUrl() async {
  //   final url = RemoteConfigService.instance.appUrl;
  //
  //   final uri = Uri.parse(url);
  //
  //   if (await canLaunchUrl(uri)) {
  //     await launchUrl(uri, mode: LaunchMode.externalApplication);
  //   }
  }
}
