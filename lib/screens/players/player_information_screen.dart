import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/players/player_information_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class PlayerInformationScreen extends GetView<PlayerInformationController> {
  const PlayerInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = controller.player;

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
                  title: AppTexts.playerInformation,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.marginMedium),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: p.name,
                            fontSize: AppFontSizes.fontLarge,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.whiteColor,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (p.role.isNotEmpty) ...[
                            Spacing.height(6.h),
                            CommonText(
                              text: p.role,
                              fontSize: AppFontSizes.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: Colors.white70,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                    _AbilitiesButton(onTap: () {}),
                  ],
                ),
                Spacing.height(AppDimensions.marginMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(AppDimensions.marginMedium),
                GradientBorderCard(
                  padding: EdgeInsets.zero,
                  borderRadius: 18,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: Stack(
                      children: [
                        AspectRatio(
                          aspectRatio: 1.05,
                          child: Image.network(
                            p.imageUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.black12,
                                child: Icon(
                                  Icons.image_not_supported,
                                  color: Colors.white54,
                                  size: 48.sp,
                                ),
                              );
                            },
                          ),
                        ),
                        Positioned(
                          top: 12.h,
                          left: 12.w,
                          child: Text(
                            p.flag,
                            style: TextStyle(fontSize: 28.sp),
                          ),
                        ),
                        if (p.rating > 0)
                          Positioned(
                            bottom: 12.h,
                            left: 12.w,
                            right: 12.w,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 10.h,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.r),
                                color: Colors.black.withValues(alpha: 0.55),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CommonText(
                                    text: '${p.rating}',
                                    fontSize: AppFontSizes.fontLarge,
                                    fontWeight: AppFontWeights.bold,
                                    color: AppColors.whiteColor,
                                  ),
                                  _Stars(
                                    stars: (p.rating / 20).clamp(0, 5).round(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                Spacing.height(AppDimensions.marginMedium),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _StatItem(
                      label: AppTexts.height,
                      value: p.heightCm > 0 ? '${p.heightCm} cm' : '-',
                    ),
                    _StatItem(
                      label: AppTexts.weight,
                      value: p.weightKg > 0 ? '${p.weightKg} kg' : '-',
                    ),
                    _StatItem(
                      label: AppTexts.age,
                      value: p.age > 0 ? '${p.age}' : '-',
                    ),
                    _StatItem(
                      label: AppTexts.foot,
                      value: p.foot.isNotEmpty ? p.foot : '-',
                    ),
                  ],
                ),
                Spacing.height(AppDimensions.marginMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 130,
                  height: 130,
                ),
                Spacing.height(AppDimensions.marginMedium),
                _SectionTile(title: 'Attacking', sectionKey: 'attacking'),
                Spacing.height(12.h),
                _SectionTile(title: 'Defending', sectionKey: 'defending'),
                Spacing.height(12.h),
                // ── Hybrid native ad after every 2 items ─────────────────
                const HybridNativeAdWidget(
                  adKey: 'player_information',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(12.h),
                _SectionTile(title: 'Athleticism', sectionKey: 'athleticism'),
                Spacing.height(12.h),
                _SectionTile(title: 'Skills', sectionKey: 'skills'),
                Spacing.height(12.h),
                // ── Hybrid native ad after every 2 items ─────────────────
                const HybridNativeAdWidget(
                  adKey: 'player_information_2',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(12.h),
                _SectionTile(title: 'Player Model', sectionKey: 'model'),
                Spacing.height(12.h),
                _SectionTile(title: 'Physics', sectionKey: 'physics'),
                Spacing.height(AppDimensions.paddingXLarge40),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 130,
                  height: 130,
                ),
                Spacing.height(AppDimensions.marginMedium),
                Spacing.height(AppDimensions.paddingXLarge40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AbilitiesButton extends StatelessWidget {
  final VoidCallback? onTap;

  const _AbilitiesButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Ink(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            gradient: const LinearGradient(
              colors: [AppColors.cyanAccent, AppColors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: CommonText(
            text: AppTexts.abilities,
            fontSize: AppFontSizes.fontMedium,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.whiteColor,
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CommonText(
          text: label,
          fontSize: AppFontSizes.fontSmall,
          color: Colors.white60,
        ),
        Spacing.height(6.h),
        CommonText(
          text: value,
          fontSize: AppFontSizes.fontMedium,
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.whiteColor,
        ),
      ],
    );
  }
}

class _Stars extends StatelessWidget {
  final int stars;

  const _Stars({required this.stars});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        5,
        (i) => Icon(
          Icons.star,
          size: 18.sp,
          color: i < stars ? const Color(0xFFFFD54F) : Colors.white24,
        ),
      ),
    );
  }
}

class _SectionTile extends StatelessWidget {
  final String title;
  final String sectionKey;

  const _SectionTile({required this.title, required this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PlayerInformationController>();

    return Obx(() {
      final isExpanded = controller.expandedSections.contains(sectionKey);

      return GradientBorderCard(
        borderRadius: 18,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        onTap: () => controller.toggleSection(sectionKey),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: CommonText(
                    text: title,
                    fontSize: AppFontSizes.fontLarge,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.whiteColor,
                  ),
                ),
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: AppColors.whiteColor,
                  size: 26.sp,
                ),
              ],
            ),
            if (isExpanded) ...[
              Spacing.height(10.h),
              _SectionBody(title: title),
            ],
          ],
        ),
      );
    });
  }
}

class _SectionBody extends StatelessWidget {
  final String title;

  const _SectionBody({required this.title});

  @override
  Widget build(BuildContext context) {
    final items = switch (title) {
      'Attacking' => const [
        'Finishing',
        'Offensive Awareness',
        'Kicking Power',
      ],
      'Defending' => const ['Defensive Engagement', 'Aggression', 'Heading'],
      'Athleticism' => const ['Speed', 'Acceleration', 'Stamina'],
      'Skills' => const ['Dribbling', 'Ball Control', 'Tight Possession'],
      'Player Model' => const [
        'Body Balance',
        'Weak Foot Usage',
        'Injury Resistance',
      ],
      _ => const ['Physical Contact', 'Jump', 'Balance'],
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (t) => Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: CommonText(
                text: '• $t',
                fontSize: AppFontSizes.fontMedium,
                color: Colors.white70,
              ),
            ),
          )
          .toList(),
    );
  }
}
