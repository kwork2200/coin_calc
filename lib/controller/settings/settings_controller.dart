import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';
import '../../utils/app_texts.dart';

class SettingsController extends GetxController {

  /// APP LINK
  final String appLink =
      'https://play.google.com/store/apps/details?id=com.efootball.coincalculator.playerguide';

  /// SHARE APP
  void onShareAppTap() {
    Share.share(
      'Download this amazing app:\n$appLink',
    );
  }

  /// SEND FEEDBACK
  Future<void> onSendFeedbackTap() async {

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: AppTexts.supportEmail,
      queryParameters: {
        'subject': 'App Feedback',
      },
    );

    // if (await canLaunchUrl(emailUri)) {
    //   await launchUrl(emailUri);
    // }
  }

  /// PRIVACY POLICY
  void onPrivacyPolicyTap() {
    Get.toNamed(AppRoutes.privacyPolicy);
  }

  /// ABOUT US
  void onAboutUsTap() {
    Get.toNamed(AppRoutes.aboutUs);
  }

  /// CONTACT US
  void onContactUsTap() {
    Get.toNamed(AppRoutes.contactUs);
  }

  /// TERMS & CONDITIONS
  void onTermsConditionsTap() {
    Get.toNamed(AppRoutes.termsConditions);
  }

  Future<void> openRemoteUrl() async {
    final url = RemoteConfigService.instance.appUrl;

    final uri = Uri.parse(url);

    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
  }

  void onAdTap() {
    openRemoteUrl();
  }
}