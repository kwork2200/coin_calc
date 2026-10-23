import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../controller/teams/saved_team_detail_controller.dart';
import '../../models/formation_model.dart';
import '../../models/player_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_button.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class SavedTeamDetailScreen extends GetView<SavedTeamDetailController> {
  const SavedTeamDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final team = controller.team;

    return AdOnBackWrapper(
      child: Scaffold(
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
                DarkScreenHeader(
                  title: team.name,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.marginMedium),
                GradientBorderCard(
                  borderRadius: 18,
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 14.h,
                  ),
                  child: CommonText(
                    text: team.formationName,
                    fontSize: AppFontSizes.fontLarge,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.whiteColor,
                    textAlign: TextAlign.center,
                    softWrap: true,
                  ),
                ),
                Spacing.height(AppDimensions.marginMedium),
                const AdBannerStrip(text: AppTexts.adBannerActivateCoin),
                Spacing.height(AppDimensions.marginMedium),
                _PitchCard(
                  formation: controller.formation,
                  playersBySpotId: controller.playersBySpotId,
                ),
                Spacing.height(AppDimensions.marginMedium),
                const AdBannerStrip(text: AppTexts.adBannerRedeemText),
                Spacing.height(AppDimensions.marginMedium),
                CommonButton(
                  text: 'Delete Team',
                  onPressed: () => controller.deleteTeam(),
                  height: 52.h,
                  backgroundColor: Colors.redAccent,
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

class _PitchCard extends StatelessWidget {
  final FormationModel formation;
  final Map<String, PlayerModel> playersBySpotId;

  const _PitchCard({required this.formation, required this.playersBySpotId});

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      borderRadius: 18,
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: AspectRatio(
          aspectRatio: 0.78,
          child: Container(
            color: const Color(0xFF1B5E20),
            child: Stack(
              children: [
                CustomPaint(painter: _PitchPainter()),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final w = constraints.maxWidth;
                    final h = constraints.maxHeight;

                    return Stack(
                      children: formation.spots.map((spot) {
                        final p = playersBySpotId[spot.id];
                        return Positioned(
                          left: spot.offset.dx * w - 26.w,
                          top: spot.offset.dy * h - 30.w,
                          child: _Spot(
                            label: spot.label,
                            imageUrl: p?.imageUrl,
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Spot extends StatelessWidget {
  final String label;
  final String? imageUrl;

  const _Spot({required this.label, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final hasPlayer = (imageUrl ?? '').isNotEmpty;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 52.w,
          height: 52.w,
          child: Container(
            width: 52.w,
            height: 52.w,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.6),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 1.4,
              ),
            ),
            child: ClipOval(
              child: hasPlayer
                  ? Image.network(
                      imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.person,
                          color: Colors.white54,
                          size: 26.sp,
                        );
                      },
                    )
                  : Icon(Icons.person, color: Colors.white, size: 26.sp),
            ),
          ),
        ),
        SizedBox(height: 6.h),
        CommonText(
          text: label,
          fontSize: 12.sp,
          fontWeight: AppFontWeights.medium,
          color: AppColors.whiteColor,
        ),
      ],
    );
  }
}

class _PitchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = Colors.white.withValues(alpha: 0.65);

    final rect = Rect.fromLTWH(8, 8, size.width - 16, size.height - 16);
    canvas.drawRect(rect, paint);

    canvas.drawLine(
      Offset(rect.left, rect.center.dy),
      Offset(rect.right, rect.center.dy),
      paint,
    );

    canvas.drawCircle(rect.center, rect.width * 0.14, paint);

    final topBox = Rect.fromLTWH(
      rect.left + rect.width * 0.23,
      rect.top,
      rect.width * 0.54,
      rect.height * 0.18,
    );
    canvas.drawRect(topBox, paint);

    final bottomBox = Rect.fromLTWH(
      rect.left + rect.width * 0.23,
      rect.bottom - rect.height * 0.18,
      rect.width * 0.54,
      rect.height * 0.18,
    );
    canvas.drawRect(bottomBox, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
