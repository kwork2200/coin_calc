import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/beginner_guide/beginner_guide_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/guide_menu_icons.dart';
import '../../widgets/components/home_list_tile_card.dart';
import '../../widgets/components/quiz_promo_card.dart';
import '../../widgets/components/spacing_widget.dart';


class BeginnerGuideScreen extends GetView<BeginnerGuideController> {
  const BeginnerGuideScreen({super.key});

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
                  title: AppTexts.beginnerGuide,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                HomeListTileCard(
                  title: AppTexts.beginnerGuide,
                  leading: GuideMenuIcons.beginnerGuide(),
                  onTap: controller.onBeginnerGuideItemTap,
                ),
                Spacing.height(15),
                HomeListTileCard(
                  title: AppTexts.advancedGuide,
                  leading: GuideMenuIcons.advancedGuide(),
                  onTap: controller.onAdvancedGuideTap,
                ),
                Spacing.height(15),
                // ── Hybrid native ad after every 2 items ─────────────────────
                const HybridNativeAdWidget(
                  adKey: 'beginner_guide',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(15),
                // QuizPromoCard(
                //   title: AppTexts.quizForCoins,
                //   description: AppTexts.quizForCoinsDescAlt,
                //   promoText: AppTexts.free5000Coins,
                //   buttonText: AppTexts.clickNow,
                //   onTap: controller.onQuizAdTap,
                // ),
                // Spacing.height(15),
                HomeListTileCard(
                  title: AppTexts.tutorialGuide,
                  leading: GuideMenuIcons.tutorialGuide(),
                  onTap: controller.onTutorialGuideTap,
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
