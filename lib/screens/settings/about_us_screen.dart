import 'package:flutter/material.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/info_sections_card.dart';
import '../../widgets/components/spacing_widget.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  /// About us ke sections.
  static const List<Map<String, String>> _sections = [
    {
      'title': '1. About the App',
      'body':
          'Coin Calc for eFootball is a free companion app for eFootball '
          'players. It helps you calculate GP and coin rewards, plan your '
          'squads, follow beginner and advanced guides and improve your '
          'overall gameplay.',
    },
    {
      'title': '2. What You Can Do',
      'body':
          'Calculate match earnings, convert coins, check player information, '
          'build and save squads, solve quizzes, spin the wheel and win '
          'scratch rewards — all from one place.',
    },
    {
      'title': '3. Our Goal',
      'body':
          'Our goal is to give eFootball players a fast, simple and completely '
          'free toolkit, and to keep it updated with new guides, tools and '
          'features.',
    },
    {
      'title': '4. Disclaimer',
      'body':
          'This is an unofficial, fan-made app. It is not affiliated with, '
          'endorsed by, sponsored by or associated with Konami or any of '
          'its subsidiaries or affiliates. All game names, logos and '
          'trademarks belong to their respective owners.',
    },
    {
      'title': '5. Contact Us',
      'body':
          'Email: ${AppTexts.supportEmail}\n'
          'Phone: ${AppTexts.supportPhone}\n\n'
          'Suggestions and feedback are always welcome.',
    },
  ];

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
                  title: AppTexts.aboutUs,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                InfoSectionsCard(sections: _sections.take(1).toList()),
                Spacing.height(12),
                // ── Hybrid native ad ──────────────────────────────────────
                const HybridNativeAdWidget(
                  adKey: 'about_us',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(12),
                InfoSectionsCard(sections: _sections.skip(1).toList()),
                Spacing.height(AppDimensions.marginMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
