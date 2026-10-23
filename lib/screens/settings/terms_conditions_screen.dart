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

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  /// Terms & conditions ke sections.
  static const List<Map<String, String>> _sections = [
    {
      'title': '1. Acceptance of Terms',
      'body':
          'By downloading or using this app you agree to these Terms and '
          'Conditions. If you do not agree with any part of these terms, '
          'please do not use the app.',
    },
    {
      'title': '2. Use of the App',
      'body':
          'The app is provided for your personal and non-commercial use. You '
          'agree not to copy, modify, resell or redistribute the app or its '
          'content, and not to use it for any unlawful purpose.',
    },
    {
      'title': '3. No Affiliation',
      'body':
          'This is an unofficial, fan-made app. It is not affiliated with, '
          'endorsed by, sponsored by or associated with Konami or any of '
          'its subsidiaries or affiliates. All game names, logos and '
          'trademarks belong to their respective owners.',
    },
    {
      'title': '4. Coins, GP and Rewards',
      'body':
          'GP values, coin amounts, quiz rewards and redeem codes shown in the '
          'app are for guidance and entertainment only. They have no real '
          'money value, cannot be exchanged for cash and may not match the '
          'values inside the game exactly.',
    },
    {
      'title': '5. Advertisements',
      'body':
          'The app is supported by third-party advertisements. We are not '
          'responsible for the content of those ads or for any product or '
          'service offered through them.',
    },
    {
      'title': '6. Intellectual Property',
      'body':
          'All content created by us, including the app design, guides and '
          'text, belongs to us. Third-party names and logos remain the '
          'property of their respective owners.',
    },
    {
      'title': '7. Saved Data',
      'body':
          'Your saved squads and preferences are stored on your device only. '
          'If you clear the app data or uninstall the app, this data will '
          'be removed and cannot be recovered by us.',
    },
    {
      'title': '8. Limitation of Liability',
      'body':
          'The app is provided on an "as is" and "as available" basis without '
          'any warranty. We are not liable for any loss, damage or '
          'in-game outcome resulting from the use of the app.',
    },
    {
      'title': '9. Changes to These Terms',
      'body':
          'We may update these Terms and Conditions from time to time. The '
          'latest version is always available inside the app.',
    },
    {
      'title': '10. Contact Us',
      'body':
          'Email: ${AppTexts.supportEmail}\n'
          'Phone: ${AppTexts.supportPhone}\n\n'
          'For any question about these Terms and Conditions, feel free to '
          'reach us on the above details.',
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
                  title: AppTexts.termsConditions,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                InfoSectionsCard(sections: _sections.take(1).toList()),
                Spacing.height(12),
                // ── Hybrid native ad ──────────────────────────────────────
                const HybridNativeAdWidget(
                  adKey: 'terms_conditions',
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
