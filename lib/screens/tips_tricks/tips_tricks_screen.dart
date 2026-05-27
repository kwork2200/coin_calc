import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


import '../../controller/tips_tricks/tips_tricks_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/home_list_tile_card.dart';
import '../../widgets/components/quiz_promo_card.dart';
import '../../widgets/components/spacing_widget.dart';
import '../../widgets/components/tips_menu_icons.dart';

class TipsTricksScreen extends GetView<TipsTricksController> {
  const TipsTricksScreen({super.key});

  static final double _gap = AppDimensions.paddingSmall + 2.h;

  @override
  Widget build(BuildContext context) {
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
              const DarkScreenHeader(title: AppTexts.tipsTricks,isHeaderBar: true),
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
              QuizPromoCard(
                title: AppTexts.quizForCoins,
                description: AppTexts.quizForCoinsDesc,
                promoText: AppTexts.free2000Coins,
                buttonText: AppTexts.clickNow,
                onTap: controller.onQuizAdTap,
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
    );
  }
}
