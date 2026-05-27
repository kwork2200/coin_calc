import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../services/remote_config_service.dart';

class SettingsController extends GetxController {

  /// APP LINK
  final String appLink =
      'https://play.google.com/store/apps/details?id=com.efootball.coincalculator.playerguide';

  /// PRIVACY POLICY LINK
  final String privacyPolicyLink =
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
      path: 'support@yourapp.com',
      queryParameters: {
        'subject': 'App Feedback',
      },
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  /// PRIVACY POLICY
  Future<void> onPrivacyPolicyTap() async {


    final Uri url = Uri.parse(privacyPolicyLink);

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }
  Future<void> openRemoteUrl() async {
    final url = RemoteConfigService().appUrl;

    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void onAdTap() {
    openRemoteUrl();
  }
}