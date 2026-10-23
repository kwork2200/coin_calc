import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../models/guide_item_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/constants.dart';
import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class GuideDetailScreen extends StatelessWidget {
  const GuideDetailScreen({super.key});

  String _buildShareText(GuideItemModel item) {
    final steps = item.steps
        .asMap()
        .entries
        .map((e) => '${e.key + 1}. ${e.value}')
        .join('\n');
    return 'Title: ${item.title}\n\nContent: ${item.content}\n\nSteps:\n$steps\n\nPro tip: ${item.proTip}';
  }

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map;
    final item = args['item'] as GuideItemModel;
    final shareText = _buildShareText(item);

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
                  title: 'Guide',
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                GradientBorderCard(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 18.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _LabeledLine(
                        label: 'Title:',
                        labelColor: AppColors.greenColor,
                        value: item.title,
                      ),
                      Spacing.height(10),
                      _LabeledLine(
                        label: 'Content:',
                        labelColor: AppColors.coinYellow,
                        value: item.content,
                      ),
                      Spacing.height(10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: 'Steps:',
                            fontSize: AppFontSizes.fontXMedium,
                            fontWeight: AppFontWeights.semiBold,
                            color: AppColors.redAccentColor,
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: item.steps
                                  .asMap()
                                  .entries
                                  .map(
                                    (e) => Padding(
                                      padding: EdgeInsets.only(bottom: 6.h),
                                      child: CommonText(
                                        text: '${e.key + 1}. ${e.value}',
                                        fontSize: AppFontSizes.fontXMedium,
                                        fontWeight: AppFontWeights.medium,
                                        color: AppColors.whiteColor,
                                        softWrap: true,
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Spacing.height(14),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Pro tip: ',
                        style: TextStyle(
                          color: AppColors.cyanAccent,
                          fontSize: AppFontSizes.fontXMedium,
                          fontWeight: AppFontWeights.semiBold,
                        ),
                      ),
                      TextSpan(
                        text: item.proTip,
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: AppFontSizes.fontXMedium,
                          fontWeight: AppFontWeights.medium,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                // ── Hybrid native ad (above Copy / Share) ───────────────────
                const HybridNativeAdWidget(
                  adKey: 'guide_detail',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                Row(
                  children: [
                    Expanded(
                      child: _ActionButton(
                        icon: Icons.copy_rounded,
                        text: 'Copy',
                        onTap: () async {
                          await Clipboard.setData(
                            ClipboardData(text: shareText),
                          );
                          Constants.showCommonSnackBar(message: 'Copied');
                        },
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: _ActionButton(
                        icon: Icons.send_rounded,
                        text: 'Share',
                        onTap: () => Constants.sharePlainText(
                          shareText,
                          subject: item.title,
                        ),
                      ),
                    ),
                  ],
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

class _LabeledLine extends StatelessWidget {
  final String label;
  final Color labelColor;
  final String value;

  const _LabeledLine({
    required this.label,
    required this.labelColor,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonText(
          text: label,
          fontSize: AppFontSizes.fontXMedium,
          fontWeight: AppFontWeights.semiBold,
          color: labelColor,
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: CommonText(
            text: value,
            fontSize: AppFontSizes.fontXMedium,
            fontWeight: AppFontWeights.medium,
            color: AppColors.whiteColor,
            softWrap: true,
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  const _ActionButton({required this.icon, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Container(
          height: 54.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            gradient: const LinearGradient(
              colors: [AppColors.cyanAccent, AppColors.purpleAccent],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppColors.whiteColor, size: 22.sp),
              SizedBox(width: 10.w),
              CommonText(
                text: text,
                fontSize: AppFontSizes.fontXMedium,
                fontWeight: AppFontWeights.semiBold,
                color: AppColors.whiteColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
