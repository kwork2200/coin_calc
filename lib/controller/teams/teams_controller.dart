import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/formation_model.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';

class TeamsController extends GetxController {
  Future<void> onBookmarkTap() async {
    final url = RemoteConfigService().appUrl;

    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    Get.toNamed(AppRoutes.savedTeams);
  }

  Future<void> onFormationTap(FormationModel formation) async {
    final url = RemoteConfigService().appUrl;

    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    Get.toNamed(AppRoutes.squadBuilder, arguments: formation);
  }
}
