import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppLifecycleService extends GetxController with WidgetsBindingObserver {
  static AppLifecycleService get to => Get.find();

  final isAppInBackground = false.obs;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
        isAppInBackground.value = true;
        break;

      case AppLifecycleState.resumed:
        // App Open Ad is shown only on cold start (from the splash screen),
        // never on resume, so nothing to do here.
        isAppInBackground.value = false;
        break;

      default:
        break;
    }
  }
}
