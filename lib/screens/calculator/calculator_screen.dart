import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/calculator/calculator_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/calculator_menu_icons.dart';
import '../../widgets/components/calculator_menu_tile.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/quiz_promo_card_horizontal.dart';
import '../../widgets/components/spacing_widget.dart';


class CalculatorScreen extends GetView<CalculatorController> {
  const CalculatorScreen({super.key});

  static const double _gap = AppDimensions.marginSmall;

  @override
  Widget build(BuildContext context) {
    return AdOnBackWrapper(
      child: Scaffold(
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
                DarkScreenHeader(
                  title: AppTexts.calculator,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.marginMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding_player_style',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(AppDimensions.marginMedium),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CalculatorMenuTile(
                        label: AppTexts.gpCalculator,
                        icon: CalculatorMenuIcons.gpCalculator(),
                        onTap: controller.onGpCalculatorTap,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: CalculatorMenuTile(
                        label: AppTexts.coinCalculator,
                        icon: CalculatorMenuIcons.coinCalculator(),
                        onTap: controller.onCoinCalculatorTap,
                      ),
                    ),
                  ],
                ),
                Spacing.height(_gap),
                Row(
                  children: [
                    Expanded(
                      child: CalculatorMenuTile(
                        label: AppTexts.convertCoins,
                        icon: CalculatorMenuIcons.convertCoins(),
                        onTap: controller.onConvertCoinsTap,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    const Expanded(child: SizedBox()),
                  ],
                ),
                Spacing.height(AppDimensions.marginMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding_player_style',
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
