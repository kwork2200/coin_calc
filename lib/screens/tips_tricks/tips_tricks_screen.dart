import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/tips_tricks/tips_tricks_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/home_list_tile_card.dart';
import '../../widgets/components/spacing_widget.dart';
import '../../widgets/components/tips_menu_icons.dart';

class TipsTricksScreen extends GetView<TipsTricksController> {
  const TipsTricksScreen({super.key});

  static final double _gap = AppDimensions.paddingSmall + 2.h;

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
                  title: AppTexts.tipsTricks,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.marginMedium),
                HomeListTileCard(
                  title: AppTexts.beginnerTips,
                  leading: TipsMenuIcons.beginnerTips(),
                  onTap: controller.onBeginnerTipsTap,
                ),
                Spacing.height(_gap),
                HomeListTileCard(
                  title: AppTexts.attackingTips,
                  leading: TipsMenuIcons.attackingTips(),
                  onTap: controller.onAttackingTipsTap,
                ),
                Spacing.height(_gap),
                // ── Hybrid native ad after every 2 items ─────────────────────
                const HybridNativeAdWidget(
                  adKey: 'tips_tricks',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(_gap),
                HomeListTileCard(
                  title: AppTexts.defendingTips,
                  leading: TipsMenuIcons.defendingTips(),
                  onTap: controller.onDefendingTipsTap,
                ),
                Spacing.height(_gap),
                HomeListTileCard(
                  title: AppTexts.skillsDribbling,
                  leading: TipsMenuIcons.skillsDribbling(),
                  onTap: controller.onSkillsDribblingTap,
                ),
                Spacing.height(_gap),
                // ── Hybrid native ad after every 2 items ─────────────────────
                const HybridNativeAdWidget(
                  adKey: 'tips_tricks_2',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(_gap),
                HomeListTileCard(
                  title: AppTexts.advancedTricks,
                  leading: TipsMenuIcons.advancedTricks(),
                  onTap: controller.onAdvancedTricksTap,
                ),
                Spacing.height(AppDimensions.paddingXLarge40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
