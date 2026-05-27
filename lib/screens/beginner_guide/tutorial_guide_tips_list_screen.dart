import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/beginner_guide/beginner_guide_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/home_list_tile_card.dart';
import '../../widgets/components/home_menu_icons.dart';
import '../../widgets/components/spacing_widget.dart';

class TutorialGuideTipsListScreen extends GetView<BeginnerGuideController> {
  const TutorialGuideTipsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final guideTiles = <Widget>[];
    for (var i = 0; i < controller.tutorialGuideItems.length; i++) {
      final item = controller.tutorialGuideItems[i];
      guideTiles.add(
        HomeListTileCard(
          title: item.title,
          leading: HomeMenuIcons.beginnerGuide(),
          onTap: () => controller.onGuideItemTap(item, AppTexts.free2000Coins),
        ),
      );

      if (i == 2) {
        guideTiles.addAll([
          Spacing.height(15),
          const AdBannerStrip(text: AppTexts.adBannerText),
          Spacing.height(15),
          const AdBannerStrip(text: AppTexts.adBannerActivatePlayer),
          Spacing.height(15),
          const AdBannerStrip(text: AppTexts.adBannerRedeemText),
        ]);
      }

      if (i != controller.tutorialGuideItems.length - 1) {
        guideTiles.add(Spacing.height(15));
      }
    }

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
              const DarkScreenHeader(title: AppTexts.tutorialGuide, isHeaderBar: true),
              Spacing.height(AppDimensions.paddingXMedium),
              ...guideTiles,
              Spacing.height(AppDimensions.marginMedium),
            ],
          ),
        ),
      ),
    );
  }
}

