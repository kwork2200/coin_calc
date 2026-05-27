import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


import '../../controller/players/players_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/player_card.dart';
import '../../widgets/components/quiz_promo_card_horizontal.dart';
import '../../widgets/components/spacing_widget.dart';

class PlayersScreen extends GetView<PlayersController> {
  const PlayersScreen({super.key});

  static const double _gap = AppDimensions.marginSmall;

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
              const DarkScreenHeader(title: AppTexts.players,isHeaderBar: true),
              Spacing.height(AppDimensions.marginMedium),
              QuizPromoCardHorizontal(
                title: AppTexts.quizForCoins,
                description: AppTexts.quizForCoinsShort,
                promoText: AppTexts.free5000Coins,
                buttonText: AppTexts.clickNow,
                onTap: controller.onQuizAdTap,
              ),
              Spacing.height(AppDimensions.marginMedium),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12.h,
                  crossAxisSpacing: 12.w,
                  childAspectRatio: 0.75,
                ),
                itemCount: controller.players.length,
                itemBuilder: (context, index) {
                  final player = controller.players[index];
                  return PlayerCard(
                    player: player,
                    onTap: () => controller.onPlayerTap(player),
                  );
                },
              ),
              Spacing.height(AppDimensions.marginMedium),
              AdBannerStrip(text: AppTexts.adBannerText),
              Spacing.height(_gap),
              AdBannerStrip(text: AppTexts.adBannerActivatePlayer),
              Spacing.height(_gap),
              AdBannerStrip(text: AppTexts.adBannerRedeemText),
              Spacing.height(AppDimensions.paddingXLarge40),
            ],
          ),
        ),
      ),
    );
  }
}
