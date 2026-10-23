import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../ads/interstitial_ad_manager.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';

class CalculatorController extends GetxController {
  final TextEditingController totalMatchesController = TextEditingController();
  final TextEditingController winRateController = TextEditingController();
  final RxDouble totalGp = 0.0.obs;

  final TextEditingController dailyCoinsController = TextEditingController();
  final TextEditingController eventCoinsController = TextEditingController();
  final TextEditingController daysPlayedController = TextEditingController();
  final RxInt totalCoinsEarned = 0.obs;

  final TextEditingController convertCoinsController = TextEditingController();
  final RxDouble estimatedUsd = 0.0.obs;

  final List<TextInputFormatter> intInputFormatters = [
    FilteringTextInputFormatter.digitsOnly,
  ];

  final List<TextInputFormatter> doubleInputFormatters = [
    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
  ];

  void resetGp() {
    totalMatchesController.clear();
    winRateController.clear();
    totalGp.value = 0.0;
  }

  void resetCoinCalculator() {
    dailyCoinsController.clear();
    eventCoinsController.clear();
    daysPlayedController.clear();
    totalCoinsEarned.value = 0;
  }

  void resetConvertCoins() {
    convertCoinsController.clear();
    estimatedUsd.value = 0.0;
  }

  void calculateGp() {
    final matches = int.tryParse(totalMatchesController.text.trim()) ?? 0;
    final winRate = double.tryParse(winRateController.text.trim()) ?? 0.0;
    totalGp.value = matches * winRate * 5;
  }

  void calculateCoins() {
    final daily = int.tryParse(dailyCoinsController.text.trim()) ?? 0;
    final event = int.tryParse(eventCoinsController.text.trim()) ?? 0;
    final days = int.tryParse(daysPlayedController.text.trim()) ?? 0;
    totalCoinsEarned.value = (daily + event) * days;
  }

  void convertToUsd() {
    final coins = double.tryParse(convertCoinsController.text.trim()) ?? 0.0;
    estimatedUsd.value = coins * 0.01;
  }

  Future<void> onGpCalculatorTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    resetGp();
    Get.toNamed(AppRoutes.gpCalculator);
  }

  Future<void> onCoinCalculatorTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    resetCoinCalculator();
    Get.toNamed(AppRoutes.coinCalculator);
  }

  Future<void> onConvertCoinsTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    resetConvertCoins();
    Get.toNamed(AppRoutes.convertCoins);
  }

  void onQuizAdTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.quiz);
  }

  Future<void> openRemoteUrl() async {
    final url = RemoteConfigService.instance.appUrl;

    final uri = Uri.parse(url);

    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
  }

  @override
  void onClose() {
    totalMatchesController.dispose();
    winRateController.dispose();
    dailyCoinsController.dispose();
    eventCoinsController.dispose();
    daysPlayedController.dispose();
    convertCoinsController.dispose();
    super.onClose();
  }
}
