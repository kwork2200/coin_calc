import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/teams/saved_teams_controller.dart';
import '../../models/saved_team_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class SavedTeamsScreen extends GetView<SavedTeamsController> {
  const SavedTeamsScreen({super.key});

  /// Kitne item ke baad native ad aayega.
  static const int _adEveryItems = 2;

  /// Saved teams list — har 2 item ke beech hybrid native ad.
  List<Widget> _buildTeamList(List<SavedTeamModel> teams) {
    final items = <Widget>[];

    for (var i = 0; i < teams.length; i++) {
      final t = teams[i];
      items.add(
        _SavedTeamTile(
          team: t,
          onTap: () => controller.onOpenTeam(t),
          onDelete: () => controller.onDeleteTeam(t),
        ),
      );

      final isLast = i == teams.length - 1;

      // ── Hybrid native ad after every 2 items ───────────────────────────
      if (!isLast && (i + 1) % _adEveryItems == 0) {
        items.add(Spacing.height(12.h));
        items.add(
          const HybridNativeAdWidget(
            adKey: 'saved_teams',
            smallHeight: 70,
            height: 130,
          ),
        );
      }

      if (!isLast) {
        items.add(Spacing.height(12.h));
      }
    }

    return items;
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
                  title: 'Saved Teams',
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.marginMedium),
                Obx(() {
                  final teams = controller.teams;
                  if (teams.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.only(top: 40.h),
                      child: CommonText(
                        text: 'No saved teams',
                        fontSize: AppFontSizes.fontLarge,
                        fontWeight: AppFontWeights.semiBold,
                        color: Colors.white70,
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  return Column(children: _buildTeamList(teams));
                }),
                Spacing.height(AppDimensions.marginMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(AppDimensions.paddingXLarge40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SavedTeamTile extends StatelessWidget {
  final SavedTeamModel team;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const _SavedTeamTile({required this.team, this.onTap, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      borderRadius: 18,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44.w,
            height: 44.w,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.35),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white24, width: 1),
            ),
            child: Icon(
              Icons.groups_rounded,
              color: Colors.white70,
              size: 22.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: team.name,
                  fontSize: AppFontSizes.fontLarge,
                  fontWeight: AppFontWeights.semiBold,
                  color: AppColors.whiteColor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                CommonText(
                  text: 'Formation: ${team.formationName}',
                  fontSize: AppFontSizes.fontSmall,
                  color: Colors.white60,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          GestureDetector(
            onTap: onDelete,
            child: Icon(
              Icons.delete_rounded,
              color: Colors.redAccent,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 10.w),
          GradientBorderCard(
            isHeaderBar: true,
            borderRadius: 12,
            padding: EdgeInsets.all(8.w),
            onTap: onTap,
            child: Icon(
              Icons.chevron_right_rounded,
              color: Colors.white,
              size: 20.sp,
            ),
          ),
        ],
      ),
    );
  }
}
