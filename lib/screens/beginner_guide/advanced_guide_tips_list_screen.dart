import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/beginner_guide/beginner_guide_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/home_list_tile_card.dart';
import '../../widgets/components/home_menu_icons.dart';
import '../../widgets/components/spacing_widget.dart';

class AdvancedGuideTipsListScreen extends GetView<BeginnerGuideController> {
  const AdvancedGuideTipsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final guideTiles = <Widget>[];
    final items = controller.advancedGuideItems;
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      guideTiles.add(
        HomeListTileCard(
          title: item.title,
          leading: HomeMenuIcons.beginnerGuide(),
          onTap: () => controller.onGuideItemTap(item, AppTexts.free5000Coins),
        ),
      );

      final isLast = i == items.length - 1;

      // ── Hybrid native ad after every 2 items ─────────────────────────
      if (!isLast && (i + 1) % 2 == 0) {
        guideTiles.add(Spacing.height(15));
        guideTiles.add(
          const HybridNativeAdWidget(
            adKey: 'advanced_guide_tips',
            smallHeight: 70,
            height: 130,
          ),
        );
      }

      if (!isLast) {
        guideTiles.add(Spacing.height(15));
      }
    }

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
                  title: AppTexts.advancedGuide,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                ...guideTiles,
                Spacing.height(AppDimensions.marginMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
