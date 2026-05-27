import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/calculator/calculator_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/quiz_promo_card_horizontal.dart';
import '../../widgets/components/spacing_widget.dart';

class ConvertCoinsScreen extends GetView<CalculatorController> {
  const ConvertCoinsScreen({super.key});

  Widget _coinsIllustration() {
    return Container(
      height: 180.h,
      alignment: Alignment.center,
      child: Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        alignment: WrapAlignment.center,
        children: List.generate(
          18,
          (i) => Icon(
            Icons.monetization_on,
            color: AppColors.coinYellow,
            size: 34.sp,
          ),
        ),
      ),
    );
  }

  Widget _input() {
    return GradientBorderCard(
      padding: EdgeInsets.zero,
      child: Container(
        height: 58.h,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        alignment: Alignment.centerLeft,
        child: TextField(
          controller: controller.convertCoinsController,
          keyboardType: TextInputType.number,
          inputFormatters: controller.doubleInputFormatters,
          style: TextStyle(
            fontSize: AppFontSizes.fontXMedium,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.whiteColor,
          ),
          decoration: InputDecoration(
            hintText: 'Enter Coins',
            hintStyle: TextStyle(
              color: Colors.white54,
              fontSize: AppFontSizes.fontXMedium,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  Widget _gradientButton({required String text, required VoidCallback onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Container(
          height: 56.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            gradient: const LinearGradient(
              colors: [AppColors.cyanAccent, AppColors.purpleAccent],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          alignment: Alignment.center,
          child: CommonText(
            text: text,
            fontSize: AppFontSizes.fontXMedium,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.whiteColor,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMedium,
            vertical: AppDimensions.paddingSmall,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const DarkScreenHeader(title: 'Convert Coins (USD)', isHeaderBar: true),
              Spacing.height(AppDimensions.marginMedium),
              _coinsIllustration(),
              CommonText(
                text:
                    'Curious about how much your coins are worth? Instantly convert them into USD and get an estimated real-world value. All values shown are estimates for informational purposes only.',
                fontSize: AppFontSizes.fontXMedium,
                fontWeight: AppFontWeights.medium,
                color: Colors.white70,
                textAlign: TextAlign.center,
                softWrap: true,
                textHeight: 1.25,
              ),
              Spacing.height(14),
              QuizPromoCardHorizontal(
                title: AppTexts.quizForCoins,
                description: AppTexts.quizForCoinsShort,
                promoText: AppTexts.free2000Coins,
                buttonText: AppTexts.clickNow,
                onTap: controller.onQuizAdTap,
              ),
              Spacing.height(18),
              _input(),
              Spacing.height(14),
              Obx(
                () => CommonText(
                  text:
                      'This is your estimated coins value ${controller.estimatedUsd.value.toStringAsFixed(2)} in dollars.',
                  fontSize: AppFontSizes.fontLarge,
                  fontWeight: AppFontWeights.semiBold,
                  color: AppColors.whiteColor,
                  textAlign: TextAlign.center,
                  softWrap: true,
                ),
              ),
              Spacing.height(18),
              _gradientButton(text: 'Convert', onTap: controller.convertToUsd),
              Spacing.height(18),
              const AdBannerStrip(text: AppTexts.adBannerActivateCoin),
              Spacing.height(AppDimensions.marginMedium),
            ],
          ),
        ),
      ),
    );
  }
}

