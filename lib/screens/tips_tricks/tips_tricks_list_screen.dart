import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/tips_tricks/tips_tricks_controller.dart';
import '../../models/tips_tricks_item_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/home_list_tile_card.dart';
import '../../widgets/components/quiz_promo_card_horizontal.dart';
import '../../widgets/components/spacing_widget.dart';

class TipsTricksListScreen extends GetView<TipsTricksController> {
  const TipsTricksListScreen({super.key});

  Widget _tipIcon() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: AppColors.cardDark,
      ),
      alignment: Alignment.center,
      child: Icon(Icons.lightbulb, color: AppColors.coinYellow, size: 34.sp),
    );
  }

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map;
    final String title = args['title'] as String;
    final List<TipsTricksItemModel> items = (args['items'] as List).cast<TipsTricksItemModel>();
    final String listPromoText = (args['listPromoText'] as String?) ?? AppTexts.free1000Coins;
    final String detailPromoText = (args['detailPromoText'] as String?) ?? AppTexts.free5000Coins;

    final tiles = <Widget>[];
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      tiles.add(
        HomeListTileCard(
          title: item.title,
          leading: _tipIcon(),
          onTap: () => controller.onTipTap(item, title, detailPromoText),
        ),
      );

      if (i == 0) {
        tiles.addAll([
          Spacing.height(15),
          const AdBannerStrip(text: AppTexts.adBannerActivateCoin),
        ]);
      }

      if (i == 3) {
        tiles.addAll([
          Spacing.height(15),
          QuizPromoCardHorizontal(
            title: AppTexts.quizForCoins,
            description: AppTexts.quizForCoinsShort,
            promoText: listPromoText,
            buttonText: AppTexts.clickNow,
            onTap: controller.onQuizAdTap,
          ),
        ]);
      }

      if (i != items.length - 1) {
        tiles.add(Spacing.height(15));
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
              DarkScreenHeader(title: title, isHeaderBar: true),
              Spacing.height(AppDimensions.paddingXMedium),
              ...tiles,
              Spacing.height(AppDimensions.marginMedium),
            ],
          ),
        ),
      ),
    );
  }
}
