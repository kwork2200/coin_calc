import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/tips_tricks_item_model.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/quiz_promo_card_horizontal.dart';
import '../../widgets/components/spacing_widget.dart';

class TipsTricksDetailScreen extends StatelessWidget {
  const TipsTricksDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map;
    final item = args['item'] as TipsTricksItemModel;
    final promoText = (args['promoText'] as String?) ?? AppTexts.free5000Coins;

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
              const DarkScreenHeader(title: AppTexts.tipsTricks, isHeaderBar: true),
              Spacing.height(AppDimensions.paddingXMedium),
              GradientBorderCard(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'Title:',
                      fontSize: AppFontSizes.fontXMedium,
                      fontWeight: AppFontWeights.semiBold,
                      color: AppColors.greenColor,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: CommonText(
                        text: item.title,
                        fontSize: AppFontSizes.fontXMedium,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.whiteColor,
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              ),
              Spacing.height(12),
              const AdBannerStrip(text: AppTexts.adBannerActivateCoin),
              Spacing.height(12),
              GradientBorderCard(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'Description:',
                      fontSize: AppFontSizes.fontXMedium,
                      fontWeight: AppFontWeights.semiBold,
                      color: AppColors.coinYellow,
                    ),
                    Spacing.height(10),
                    CommonText(
                      text: item.description,
                      fontSize: AppFontSizes.fontXMedium,
                      fontWeight: AppFontWeights.medium,
                      color: AppColors.whiteColor,
                      softWrap: true,
                      textHeight: 1.35,
                    ),
                  ],
                ),
              ),
              Spacing.height(14),
              QuizPromoCardHorizontal(
                title: AppTexts.quizForCoins,
                description: AppTexts.quizForCoinsShort,
                promoText: promoText,
                buttonText: AppTexts.clickNow,
                onTap: () async {
                  final url = RemoteConfigService().appUrl;

                  final uri = Uri.parse(url);

                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                  Get.toNamed(AppRoutes.quiz);
                } ,
              ),
              if (item.howToUse.isNotEmpty) ...[
                Spacing.height(14),
                GradientBorderCard(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: 'How to Use:',
                        fontSize: AppFontSizes.fontXMedium,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.cyanAccent,
                      ),
                      Spacing.height(10),
                      ...item.howToUse.asMap().entries.map(
                            (e) => Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: CommonText(
                                text: '${e.key + 1}. ${e.value}',
                                fontSize: AppFontSizes.fontXMedium,
                                fontWeight: AppFontWeights.medium,
                                color: AppColors.whiteColor,
                                softWrap: true,
                              ),
                            ),
                          ),
                    ],
                  ),
                ),
              ],
              Spacing.height(AppDimensions.marginMedium),
            ],
          ),
        ),
      ),
    );
  }
}

