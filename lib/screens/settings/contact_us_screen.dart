import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  /// Email / phone app open karta hai.
  Future<void> _openUri(Uri uri) async {
    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
  }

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
                  title: AppTexts.contactUs,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                GradientBorderCard(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  child: CommonText(
                    text:
                        'Have a question, suggestion or feedback about the app? '
                        'Reach out to us on the details below and we will get '
                        'back to you as soon as possible.',
                    fontSize: AppFontSizes.fontXMedium,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.whiteColor,
                    softWrap: true,
                    textHeight: 1.35,
                  ),
                ),
                Spacing.height(12),
                // ── Hybrid native ad ──────────────────────────────────────
                const HybridNativeAdWidget(
                  adKey: 'contact_us',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(12),
                _ContactTile(
                  label: 'Email',
                  value: AppTexts.supportEmail,
                  icon: Icons.mail_rounded,
                  onTap: () => _openUri(
                    Uri(scheme: 'mailto', path: AppTexts.supportEmail),
                  ),
                ),
                Spacing.height(12),
                _ContactTile(
                  label: 'Phone',
                  value: AppTexts.supportPhone,
                  icon: Icons.call_rounded,
                  onTap: () => _openUri(
                    Uri(
                      scheme: 'tel',
                      path: AppTexts.supportPhone.replaceAll(
                        RegExp(r'[^0-9+]'),
                        '',
                      ),
                    ),
                  ),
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

/// Email / phone dikhane wala tappable tile.
class _ContactTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  const _ContactTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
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
              child: Icon(icon, color: AppColors.whiteColor, size: 26.sp),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: label,
                  fontSize: AppFontSizes.fontXMedium,
                  fontWeight: AppFontWeights.semiBold,
                  color: AppColors.coinYellow,
                ),
                Spacing.height(2),
                CommonText(
                  text: value,
                  fontSize: AppFontSizes.fontXMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.whiteColor,
                  softWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
