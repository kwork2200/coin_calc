
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../api_service/api_const.dart';
import 'app_colors.dart';
import 'app_texts.dart';

class Constants {
  
  static const String bannerText = 
      'Get your first char for free (up to Rs 50) with code FREE50! Use the coupon now (valid till 7 days only)*';

  static showCommonSnackBar({required String message, bool isError = false}) {
    Get.snackbar(
      "",
      message,
      titleText: const SizedBox(),
      backgroundColor: isError ? AppColors.redAccentColor : AppColors.whiteColor,
      colorText: AppColors.whiteColor,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.only(bottom: 30, left: 16, right: 16),
      duration: const Duration(seconds: 2),
    );
  }

  static Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  static Future<void> openShoppingUrl() async {
    try {
      await launchUrl(Uri.parse(ApiConstant.shoppingUrl));
    } catch (e) {
      Constants.showCommonSnackBar(
        message: 'Could not open shopping page',
        isError: true,
      );
    }
  }

  static Future<void> openContact(String type) async {
    Uri launchUri;
    String errorMessage;
    
    switch (type.toLowerCase()) {
      case 'phone':
        launchUri = Uri(
          scheme: 'tel',
          path: AppTexts.phoneNumberHint,
        );
        errorMessage = 'Could not make phone call';
        break;
      case 'email':
        launchUri = Uri(
          scheme: 'mailto',
          path: AppTexts.emailIdHint,
        );
        errorMessage = 'Could not open email app';
        break;
      case 'whatsapp':
        final String phoneNumber = AppTexts.phoneNumberHint.replaceAll('-', '');
        launchUri = Uri.parse('https://wa.me/$phoneNumber');
        errorMessage = 'Could not open WhatsApp';
        break;
      default:
        return;
    }
    
    try {
      await launchUrl(launchUri);
    } catch (e) {
      Constants.showCommonSnackBar(
        message: errorMessage,
        isError: true,
      );
    }
  }

  static Future<void> openWhatsAppWithText(String text) async {
    final uri = Uri.parse(
      'https://api.whatsapp.com/send?text=${Uri.encodeComponent(text)}',
    );
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        showCommonSnackBar(
          message: 'Could not open WhatsApp',
          isError: true,
        );
      }
    } catch (e) {
      showCommonSnackBar(
        message: 'Could not open WhatsApp',
        isError: true,
      );
    }
  }

  static Future<void> openEmailCompose({
    required String subject,
    required String body,
  }) async {
    final uri = Uri.parse(
      'mailto:?subject=${Uri.encodeComponent(subject)}'
      '&body=${Uri.encodeComponent(body)}',
    );
    try {
      final launched = await launchUrl(uri);
      if (!launched) {
        showCommonSnackBar(
          message: 'Could not open email app',
          isError: true,
        );
      }
    } catch (e) {
      showCommonSnackBar(
        message: 'Could not open email app',
        isError: true,
      );
    }
  }

  static Future<void> sharePlainText(String text, {String? subject}) async {
    await Share.share(text, subject: subject);
  }

}



