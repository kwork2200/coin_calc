import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/home/home_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/free_coins_promo_banner.dart';
import '../../widgets/components/home_grid_tile.dart';
import '../../widgets/components/home_list_tile_card.dart';
import '../../widgets/components/home_menu_icons.dart';
import '../../widgets/components/home_screen_header.dart';
import '../../widgets/components/quiz_promo_card.dart';
import '../../widgets/components/quiz_promo_card_horizontal.dart';
import '../../widgets/components/spacing_widget.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  static const double _sectionGap = AppDimensions.marginSmall;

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
              HomeScreenHeader(title: AppTexts.homeTitle),
              Spacing.height(AppDimensions.marginMedium),
              FreeCoinsPromoBanner(
                title: AppTexts.freeCoins,
                redeemNow: AppTexts.redeemNow,
                onRedeemTap: controller.onFreeCoinsRedeemTap,
                onTopRedeemTap: controller.onFreeCoinsRedeemTap,
              ),
              Spacing.height(_sectionGap),
              QuizPromoCardHorizontal(
                title: AppTexts.quizForCoins,
                description: AppTexts.quizForCoinsShort,
                promoText: AppTexts.free5000Coins,
                buttonText: AppTexts.clickNow,
                onTap: controller.onQuizAdHorizontalTap,
              ),
              Spacing.height(_sectionGap),
              _buildGridRow(
                leftLabel: AppTexts.beginnerGuide,
                leftIcon: HomeMenuIcons.beginnerGuide(),
                leftTap: controller.onBeginnerGuideTap,
                rightLabel: AppTexts.tipsTricks,
                rightIcon: HomeMenuIcons.tipsTricks(),
                rightTap: controller.onTipsTricksTap,
              ),
              Spacing.height(_sectionGap),
              AdBannerStrip(text: AppTexts.adBannerRedeemText),
              Spacing.height(_sectionGap),
              HomeListTileCard(
                title: AppTexts.spinWheel,
                leading: HomeMenuIcons.spinWheel(),
                onTap: controller.onSpinWheelTap,
              ),
              Spacing.height(_sectionGap),
              _buildGridRow(
                leftLabel: AppTexts.calculator,
                leftIcon: HomeMenuIcons.calculator(),
                leftTap: controller.onCalculatorTap,
                rightLabel: AppTexts.players,
                rightIcon: HomeMenuIcons.players(),
                rightTap: controller.onPlayersTap,
              ),

              // SS2 — middle
              Spacing.height(_sectionGap),
              QuizPromoCard(
                title: AppTexts.quizForCoins,
                description: AppTexts.quizForCoinsDescAlt,
                promoText: AppTexts.free1000Coins,
                buttonText: AppTexts.clickNow,
                onTap: controller.onQuizAdTap,
              ),
              Spacing.height(_sectionGap),
              HomeListTileCard(
                title: AppTexts.winScratch,
                leading: HomeMenuIcons.scratchCard(),
                onTap: controller.onWinScratchTap,
              ),
              Spacing.height(_sectionGap),
              _buildGridRow(
                leftLabel: AppTexts.teams,
                leftIcon: HomeMenuIcons.teams(),
                leftTap: controller.onTeamsTap,
                rightLabel: AppTexts.quiz,
                rightIcon: HomeMenuIcons.quiz(),
                rightTap: controller.onQuizTap,
              ),

              // SS3 — bottom
              Spacing.height(_sectionGap),
              AdBannerStrip(text: AppTexts.adBannerText),
              Spacing.height(_sectionGap),
              HomeListTileCard(
                title: AppTexts.settings,
                leading: HomeMenuIcons.settings(),
                onTap: controller.onSettingsTap,
              ),
              Spacing.height(AppDimensions.marginMedium),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridRow({
    required String leftLabel,
    required Widget leftIcon,
    required VoidCallback? leftTap,
    required String rightLabel,
    required Widget rightIcon,
    required VoidCallback? rightTap,
  }) {
    return Row(
      children: [
        Expanded(
          child: HomeGridTile(
            label: leftLabel,
            icon: leftIcon,
            onTap: leftTap,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: HomeGridTile(
            label: rightLabel,
            icon: rightIcon,
            onTap: rightTap,
          ),
        ),
      ],
    );
  }
}
