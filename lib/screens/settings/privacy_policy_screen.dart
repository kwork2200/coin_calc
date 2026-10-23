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

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  /// Privacy policy ke sections.
  static const List<Map<String, String>> _sections = [
    {
      'title': '1. Overview',
      'body':
          'This Privacy Policy explains what information the app accesses, '
          'how it is used and the choices you have while using the app.',
    },
    {
      'title': '2. Information We Collect',
      'body':
          'The app does not ask you to create an account and does not collect '
          'your name, email address, phone number, photos or contacts. '
          'Your in-app preferences (such as selected style, country, '
          'favourite player and saved squads) are stored only on your '
          'device and are not uploaded to our servers.',
    },
    {
      'title': '3. How We Use Information',
      'body':
          'Information stored on your device is used only to make the app work '
          'as expected, for example to show your saved squads or your '
          'selected preferences. We do not sell or rent your information '
          'to anyone.',
    },
    {
      'title': '4. Third-Party Advertising',
      'body':
          'The app shows ads from third-party advertising networks. These '
          'partners may collect device information such as advertising '
          'identifier, IP address, device model and approximate location '
          'to display and measure ads. Their use of this information is '
          'governed by their own privacy policies.',
    },
    {
      'title': '5. Analytics and Crash Data',
      'body':
          'We may use analytics services to understand how the app is used and '
          'to fix crashes. This data is aggregated and is not used to '
          'identify you personally.',
    },
    {
      'title': '6. Children\'s Privacy',
      'body':
          'The app is not directed to children under 13. We do not knowingly '
          'collect personal information from children. If you are a parent '
          'or guardian and believe that a child has provided personal '
          'information, please contact us so that we can remove it.',
    },
    {
      'title': '7. Data Security and Retention',
      'body':
          'Most of the data stays on your device. You can remove all locally '
          'stored data at any time by clearing the app data from your '
          'device settings or by uninstalling the app.',
    },
    {
      'title': '8. Your Choices',
      'body':
          'You can limit personalised advertising from your device settings '
          '(Android: Settings > Google > Ads; iOS: Settings > Privacy). '
          'Turning this off may not reduce the number of ads you see, but '
          'the ads may be less relevant to you.',
    },
    {
      'title': '9. Changes to This Policy',
      'body':
          'We may update this Privacy Policy from time to time. The latest '
          'version is always available inside the app.',
    },
    {
      'title': '10. Contact Us',
      'body':
          'Email: ${AppTexts.supportEmail}\n'
          'Phone: ${AppTexts.supportPhone}\n\n'
          'If you have any question about this Privacy Policy or about your '
          'data, feel free to reach us on the above details.',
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
                  title: AppTexts.privacyPolicy,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                InfoSectionsCard(sections: _sections.take(1).toList()),
                Spacing.height(12),
                // ── Hybrid native ad ──────────────────────────────────────
                const HybridNativeAdWidget(
                  adKey: 'privacy_policy',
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
