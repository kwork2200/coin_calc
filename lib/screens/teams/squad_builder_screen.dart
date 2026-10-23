import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/teams/squad_builder_controller.dart';
import '../../models/formation_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_button.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class SquadBuilderScreen extends GetView<SquadBuilderController> {
  const SquadBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formation = controller.formation;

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
                  title: AppTexts.squadBuilder,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.marginMedium),
                GradientBorderCard(
                  borderRadius: 18,
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 10.h,
                  ),
                  child: TextField(
                    controller: controller.teamNameController,
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: AppFontSizes.fontMedium,
                      fontWeight: AppFontWeights.medium,
                    ),
                    decoration: InputDecoration(
                      hintText: AppTexts.enterTeamName,
                      hintStyle: TextStyle(
                        color: Colors.white38,
                        fontSize: AppFontSizes.fontMedium,
                        fontWeight: AppFontWeights.medium,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                Spacing.height(AppDimensions.marginMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(AppDimensions.marginMedium),
                _PitchCard(formation: formation),
                Spacing.height(AppDimensions.marginMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 70,
                  height: 130,
                ),
                Spacing.height(AppDimensions.marginMedium),
                CommonButton(
                  text: AppTexts.saveTeam,
                  onPressed: () => controller.onSaveTap(),
                  height: 48.h,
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

class _PitchCard extends GetView<SquadBuilderController> {
  final FormationModel formation;

  const _PitchCard({required this.formation});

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

                    return Obx(() {
                      return Stack(
                        children: formation.spots.map((spot) {
                          final player = controller.selectedBySpot[spot.id];

                          return Positioned(
                            left: spot.offset.dx * w - 26.w,
                            top: spot.offset.dy * h - 30.w,
                            child: _SpotWidget(
                              spot: spot,
                              playerImageUrl: player?.imageUrl,
                              onTap: () => controller.onSpotTap(spot),
                            ),
                          );
                        }).toList(),
                      );
                    });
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

class _SpotWidget extends StatelessWidget {
  final FormationSpot spot;
  final String? playerImageUrl;
  final VoidCallback? onTap;

  const _SpotWidget({
    required this.spot,
    required this.playerImageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasPlayer = (playerImageUrl ?? '').isNotEmpty;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: SizedBox(
            width: 52.w,
            height: 52.w,
            child: Stack(
              children: [
                Container(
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
                            playerImageUrl!,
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
                if (hasPlayer)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 18.w,
                      height: 18.w,
                      decoration: BoxDecoration(
                        color: AppColors.cyanAccent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.2),
                      ),
                      child: Icon(
                        Icons.check,
                        size: 12.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        SizedBox(height: 6.h),
        CommonText(
          text: spot.label,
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
