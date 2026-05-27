import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/win_scratch/win_scratch_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/quiz_promo_card_horizontal.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/spacing_widget.dart';

class WinScratchScreen extends GetView<WinScratchController> {
  const WinScratchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDark,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMedium,
            vertical: AppDimensions.paddingSmall,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const DarkScreenHeader(
                title: AppTexts.winScratch,
                isHeaderBar: true,
              ),
              Spacing.height(AppDimensions.marginMedium),
              const AdBannerStrip(text: AppTexts.adBannerRedeemText),
              Spacing.height(AppDimensions.paddingXMedium),
              Align(
                alignment: Alignment.center,
                child: GradientBorderCard(
                  borderRadius: 14,
                  padding: EdgeInsets.symmetric(
                    horizontal: 45.w,
                    vertical: 12.h,
                  ),
                  child: Obx(
                    () => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.monetization_on,
                          color: AppColors.coinYellow,
                          size: 30.sp,
                        ),
                        SizedBox(width: 12.w),
                        CommonText(
                          text: controller.coins.value.toString(),
                          fontSize: AppFontSizes.fontLarge,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.whiteColor,
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Spacing.height(AppDimensions.paddingMedium),
              Center(
                child: Container(
                  width: 270.w,
                  height: 270.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24.r),
                    gradient: const RadialGradient(
                      colors: [
                        Color(0xFF7FE7FF),
                        Color(0xFF7DA6FF),
                        Color(0xFFB07CFF),
                      ],
                      center: Alignment(-0.2, -0.2),
                      radius: 1.2,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: CommonText(
                    text: 'SCRATCH\nAND\nWIN!',
                    fontSize: AppFontSizes.fontXLarge32,
                    fontWeight: AppFontWeights.black,
                    color: AppColors.whiteColor,
                    textAlign: TextAlign.center,
                    softWrap: true,
                  ),
                ),
              ),
              Spacer(),
              QuizPromoCardHorizontal(
                title: AppTexts.quizForCoins,
                description: AppTexts.quizForCoinsShort,
                promoText: AppTexts.free5000Coins,
                buttonText: AppTexts.clickNow,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
