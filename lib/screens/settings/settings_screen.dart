import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/settings/settings_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/spacing_widget.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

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
                  title: AppTexts.settings,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                _SettingsItem(
                  title: AppTexts.shareApp,
                  icon: Icons.send_rounded,
                  onTap: controller.onShareAppTap,
                ),
                Spacing.height(22),
                _SettingsItem(
                  title: AppTexts.sendFeedback,
                  icon: Icons.thumb_up_alt_rounded,
                  onTap: controller.onSendFeedbackTap,
                ),
                Spacing.height(AppDimensions.paddingXLarge),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 100,
                  height: 130,
                ),
                Spacing.height(22),
                _SettingsItem(
                  title: AppTexts.privacyPolicy,
                  icon: Icons.verified_user_rounded,
                  onTap: controller.onPrivacyPolicyTap,
                ),
                Spacing.height(22),
                _SettingsItem(
                  title: AppTexts.aboutUs,
                  icon: Icons.info_outline_rounded,
                  onTap: controller.onAboutUsTap,
                ),
                Spacing.height(AppDimensions.paddingXLarge),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 100,
                  height: 130,
                ),
                Spacing.height(22),
                _SettingsItem(
                  title: AppTexts.contactUs,
                  icon: Icons.headset_mic_rounded,
                  onTap: controller.onContactUsTap,
                ),
                Spacing.height(22),
                _SettingsItem(
                  title: AppTexts.termsConditions,
                  icon: Icons.description_rounded,
                  onTap: controller.onTermsConditionsTap,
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

class _SettingsItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onTap;

  const _SettingsItem({
    required this.title,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Row(
            children: [
              Container(
                width: 45.w,
                height: 45.w,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [AppColors.cyanAccent, AppColors.purpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Icon(icon, color: AppColors.whiteColor, size: 28.sp),
                ),
              ),
              SizedBox(width: 18.w),
              Expanded(
                child: CommonText(
                  text: title,
                  fontSize: AppFontSizes.fontLarge,
                  fontWeight: AppFontWeights.semiBold,
                  color: AppColors.whiteColor,
                  softWrap: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

