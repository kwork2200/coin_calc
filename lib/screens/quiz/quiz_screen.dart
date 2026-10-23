import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/quiz/quiz_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class QuizScreen extends GetView<QuizController> {
  const QuizScreen({super.key});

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
                  title: AppTexts.quiz,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.marginMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                Row(
                  children: [
                    Expanded(
                      child: _QuizTile(
                        title: AppTexts.coinsQuiz,
                        icon: Icon(Icons.monetization_on, color: AppColors.coinYellow, size: 52.sp),
                        onTap: controller.onCoinsQuizTap,
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: _QuizTile(
                        title: AppTexts.gameplayQuiz,
                        icon: Icon(Icons.casino, color: AppColors.whiteColor, size: 52.sp),
                        onTap: controller.onGameplayQuizTap,
                      ),
                    ),
                  ],
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                Row(
                  children: [
                    Expanded(
                      child: _QuizTile(
                        title: AppTexts.playerQuiz,
                        icon: Icon(Icons.sports_soccer, color: AppColors.whiteColor, size: 52.sp),
                        onTap: controller.onPlayerQuizTap,
                      ),
                    ),
                    SizedBox(width: 14.w),
                    const Expanded(child: SizedBox()),
                  ],
                ),
                Spacing.height(AppDimensions.paddingLarge),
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

class _QuizTile extends StatelessWidget {
  final String title;
  final Widget icon;
  final VoidCallback? onTap;

  const _QuizTile({
    required this.title,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      borderRadius: 18,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 22.h),
      onTap: onTap,
      child: SizedBox(
        height: 170.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            SizedBox(height: 16.h),
            CommonText(
              text: title,
              fontSize: AppFontSizes.fontLarge,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.whiteColor,
              textAlign: TextAlign.center,
              softWrap: true,
            ),
          ],
        ),
      ),
    );
  }
}

