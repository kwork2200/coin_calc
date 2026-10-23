import 'package:coin_calc/controller/quiz/game_play_quiz_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class GameplayQuizScreen extends GetView<GameplayQuizController> {
  const GameplayQuizScreen({super.key});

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
            child: Obx(() {
              final q = controller.currentQuestion;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DarkScreenHeader(
                    title: AppTexts.gameplayQuiz,
                    isHeaderBar: true,
                    onBack: () => handleBackWithAd(context),
                  ),
                  Spacing.height(AppDimensions.marginMedium),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GradientBorderCard(
                        isHeaderBar: true,
                        borderRadius: 12,
                        padding: EdgeInsets.symmetric(
                          horizontal: 18.w,
                          vertical: 12.h,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.monetization_on,
                              color: AppColors.coinYellow,
                              size: 20.sp,
                            ),
                            SizedBox(width: 10.w),
                            CommonText(
                              text: '${controller.coins.value}',
                              fontSize: AppFontSizes.fontLarge,
                              fontWeight: AppFontWeights.semiBold,
                              color: AppColors.whiteColor,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Spacing.height(AppDimensions.marginMedium),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: Text(
                      q.question,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.cyanAccent,
                        fontSize: 24.sp,
                        height: 1.25,
                        fontWeight: AppFontWeights.semiBold,
                      ),
                    ),
                  ),
                  Spacing.height(AppDimensions.marginMedium),
                  ...List.generate(q.options.length, (i) {
                    final label = String.fromCharCode(65 + i);
                    return Padding(
                      padding: EdgeInsets.only(bottom: 14.h),
                      child: _OptionTile(
                        label: label,
                        text: q.options[i],
                        isCorrect: i == q.correctIndex,
                        isSelected: controller.selectedIndex.value == i,
                        isRevealed: controller.selectedIndex.value != -1,
                        onTap: () => controller.onOptionTap(i),
                      ),
                    );
                  }),
                  Spacing.height(AppDimensions.marginMedium),
                  HybridNativeAdWidget(
                    adKey: 'onboarding',
                    smallHeight: 70,
                    height: 130,
                  ),
                  Spacing.height(AppDimensions.marginMedium),
                  _TimerBar(
                    secondsLeft: controller.secondsLeft.value,
                    progress: controller.progress,
                  ),
                  Spacing.height(AppDimensions.paddingXLarge40),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String label;
  final String text;
  final bool isCorrect;
  final bool isSelected;
  final bool isRevealed;
  final VoidCallback? onTap;

  const _OptionTile({
    required this.label,
    required this.text,
    required this.isCorrect,
    required this.isSelected,
    required this.isRevealed,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color? fill;
    if (isRevealed) {
      if (isCorrect) {
        fill = const Color(0xFF00E676);
      } else if (isSelected) {
        fill = const Color(0xFFFF5252);
      }
    }

    if (fill != null) {
      return GestureDetector(
        onTap: null,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(18.r),
          ),
          child: CommonText(
            text: '($label). $text',
            fontSize: AppFontSizes.fontLarge,
            fontWeight: AppFontWeights.semiBold,
            color: Colors.black,
            softWrap: true,
          ),
        ),
      );
    }

    return GradientBorderCard(
      borderRadius: 18,
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
      onTap: onTap,
      child: CommonText(
        text: '($label). $text',
        fontSize: AppFontSizes.fontLarge,
        fontWeight: AppFontWeights.semiBold,
        color: AppColors.whiteColor,
        softWrap: true,
      ),
    );
  }
}

class _TimerBar extends StatelessWidget {
  final int secondsLeft;
  final double progress;

  const _TimerBar({required this.secondsLeft, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8.h,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.purpleAccent,
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Row(
          children: [
            Icon(Icons.timer_outlined, color: Colors.white70, size: 18.sp),
            SizedBox(width: 6.w),
            CommonText(
              text: '$secondsLeft sec',
              fontSize: AppFontSizes.fontMedium,
              fontWeight: AppFontWeights.semiBold,
              color: Colors.white70,
            ),
          ],
        ),
      ],
    );
  }
}
