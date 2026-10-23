import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/calculator/calculator_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class GpCalculatorScreen extends GetView<CalculatorController> {
  const GpCalculatorScreen({super.key});

  Widget _label(String text) {
    return CommonText(
      text: text,
      fontSize: AppFontSizes.fontLarge,
      fontWeight: AppFontWeights.semiBold,
      color: AppColors.whiteColor,
    );
  }

  Widget _input({
    required TextEditingController textController,
    required String hint,
    required List inputFormatters,
  }) {
    return GradientBorderCard(
      padding: EdgeInsets.zero,
      child: Container(
        height: 58.h,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        alignment: Alignment.centerLeft,
        child: TextField(
          controller: textController,
          keyboardType: TextInputType.number,
          inputFormatters: inputFormatters.cast(),
          style: TextStyle(
            fontSize: AppFontSizes.fontXMedium,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.whiteColor,
          ),
          decoration: InputDecoration(
            hintText: hint,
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
    return AdOnBackWrapper(
      child: Scaffold(
        backgroundColor: AppColors.scaffoldDark,
        // ── Bottom Hybrid Banner Ad (fixed) ────────────────────────────────
        bottomNavigationBar: const SafeArea(
          top: false,
          child: HybridBannerAdWidget(),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMedium,
              vertical: AppDimensions.paddingSmall,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DarkScreenHeader(
                  title: 'GP Calculator',
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                _label('Total Matches :-'),
                Spacing.height(12),
                _input(
                  textController: controller.totalMatchesController,
                  hint: 'Enter Total Matches',
                  inputFormatters: controller.intInputFormatters,
                ),
                Spacing.height(16),
                _label('Win Rate(%) :-'),
                Spacing.height(12),
                _input(
                  textController: controller.winRateController,
                  hint: 'Enter Win Rate',
                  inputFormatters: controller.doubleInputFormatters,
                ),
                Spacing.height(18),
                _gradientButton(
                  text: 'Calculate',
                  onTap: controller.calculateGp,
                ),
                Spacing.height(18),
                Obx(
                  () => CommonText(
                    text:
                        'Total GP(Game Points): ${controller.totalGp.value.toStringAsFixed(1)}',
                    fontSize: AppFontSizes.fontLarge,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.whiteColor,
                    textAlign: TextAlign.center,
                    softWrap: true,
                  ),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 130,
                  height: 130,
                ),
                Spacing.height(AppDimensions.marginMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
