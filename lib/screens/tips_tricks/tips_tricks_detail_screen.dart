import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../models/tips_tricks_item_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class TipsTricksDetailScreen extends StatelessWidget {
  const TipsTricksDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map;
    final item = args['item'] as TipsTricksItemModel;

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
                  title: AppTexts.tipsTricks,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                GradientBorderCard(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 14.h,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: 'Title:',
                        fontSize: AppFontSizes.fontXMedium,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.greenColor,
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: CommonText(
                          text: item.title,
                          fontSize: AppFontSizes.fontXMedium,
                          fontWeight: AppFontWeights.semiBold,
                          color: AppColors.whiteColor,
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacing.height(12),
                HybridNativeAdWidget(
                  adKey: 'onboarding_player_style',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(12),
                GradientBorderCard(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: 'Description:',
                        fontSize: AppFontSizes.fontXMedium,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.coinYellow,
                      ),
                      Spacing.height(10),
                      CommonText(
                        text: item.description,
                        fontSize: AppFontSizes.fontXMedium,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.whiteColor,
                        softWrap: true,
                        textHeight: 1.35,
                      ),
                    ],
                  ),
                ),
                Spacing.height(14),
                // ── Hybrid native ad (QuizPromoCardHorizontal ki jagah) ─────
                const HybridNativeAdWidget(
                  adKey: 'tips_tricks_detail',
                  smallHeight: 70,
                  height: 130,
                ),
                if (item.howToUse.isNotEmpty) ...[
                  Spacing.height(14),
                  GradientBorderCard(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: 'How to Use:',
                          fontSize: AppFontSizes.fontXMedium,
                          fontWeight: AppFontWeights.semiBold,
                          color: AppColors.cyanAccent,
                        ),
                        Spacing.height(10),
                        ...item.howToUse.asMap().entries.map(
                          (e) => Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: CommonText(
                              text: '${e.key + 1}. ${e.value}',
                              fontSize: AppFontSizes.fontXMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.whiteColor,
                              softWrap: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                Spacing.height(AppDimensions.marginMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
