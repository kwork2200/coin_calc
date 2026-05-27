import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/teams/saved_teams_controller.dart';
import '../../models/saved_team_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class SavedTeamsScreen extends GetView<SavedTeamsController> {
  const SavedTeamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              const DarkScreenHeader(title: 'Saved Teams', isHeaderBar: true),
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

                return Column(
                  children: teams
                      .map((t) => Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: _SavedTeamTile(
                              team: t,
                              onTap: () => controller.onOpenTeam(t),
                              onDelete: () => controller.onDeleteTeam(t),
                            ),
                          ))
                      .toList(),
                );
              }),
              Spacing.height(AppDimensions.marginMedium),
              const AdBannerStrip(text: 'Quiz For Coins'),
              Spacing.height(AppDimensions.paddingXLarge40),
            ],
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

  const _SavedTeamTile({
    required this.team,
    this.onTap,
    this.onDelete,
  });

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
            child: Icon(Icons.groups_rounded, color: Colors.white70, size: 22.sp),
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
            child: Icon(Icons.delete_rounded, color: Colors.redAccent, size: 24.sp),
          ),
          SizedBox(width: 10.w),
          GradientBorderCard(
            isHeaderBar: true,
            borderRadius: 12,
            padding: EdgeInsets.all(8.w),
            onTap: onTap,
            child: Icon(Icons.chevron_right_rounded, color: Colors.white, size: 20.sp),
          ),
        ],
      ),
    );
  }
}
