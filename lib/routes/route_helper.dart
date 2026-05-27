import 'package:get/get.dart';

import 'app_routes.dart';

class RouteHelper {

  static void goToHome({bool showLogoDialog = false}) {
    Get.toNamed('${AppRoutes.home}?showLogoDialog=$showLogoDialog');
  }

  static void goBack() {
    Get.back();
  }

  static void goBackToHome() {
    Get.offAllNamed(AppRoutes.home);
  }

}
