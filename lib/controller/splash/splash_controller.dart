import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../ads/app_open_ad_manager.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';

class SplashController extends GetxController with GetTickerProviderStateMixin {
  late final AnimationController logoController;
  late final Animation<double> logoFade;
  late final Animation<double> logoScale;

  late final AnimationController textController;
  late final Animation<double> textFade;
  late final Animation<double> textSlide;

  late final AnimationController dotController;
  late final Animation<double> dot1;
  late final Animation<double> dot2;
  late final Animation<double> dot3;

  var showText = false.obs;

  @override
  void onInit() {
    super.onInit();

    logoController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: logoController, curve: Curves.easeIn),
    );
    logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: logoController, curve: Curves.elasticOut),
    );

    textController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: textController, curve: Curves.easeIn),
    );
    textSlide = Tween<double>(begin: 20.0, end: 0.0).animate(
      CurvedAnimation(parent: textController, curve: Curves.easeOut),
    );

    dotController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..repeat(reverse: true);

    dot1 = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(
        parent: dotController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
      ),
    );
    dot2 = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(
        parent: dotController,
        curve: const Interval(0.2, 0.8, curve: Curves.easeInOut),
      ),
    );
    dot3 = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(
        parent: dotController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeInOut),
      ),
    );
    _startAnimation();
  }

  void _startAnimation() async {
    await logoController.forward();
    showText.value = true;
    await textController.forward();
    await Future.delayed(const Duration(milliseconds: 1500));
    openRemoteUrl();

    // Show App Open Ad only on cold start (app kill / first open) after splash.
    // If ads are disabled or not loaded, this immediately continues to onboarding.
    AppOpenAdManager.instance.showAdIfAvailable(
      onAdDismissed: () => Get.offNamed(AppRoutes.onboarding),
    );
  }

  @override
  void onClose() {
    logoController.dispose();
    textController.dispose();
    dotController.dispose();
    super.onClose();
  }
  Future<void> openRemoteUrl() async {
    final url = RemoteConfigService.instance.appUrl;

    final uri = Uri.parse(url);

    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
  }
}