import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/teams/teams_controller.dart';
import '../../data/formations_data.dart';
import '../../models/formation_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class TeamsScreen extends GetView<TeamsController> {
  const TeamsScreen({super.key});

  /// Grid ke columns — 2 item = ek row.
  static const int _columns = 2;

  /// Row aur column ke beech ka gap.
  static const double _gridGap = 14;

  /// Kitne item ke baad native ad aayega (2 = har row ke baad).
  static const int _adEveryItems = 2;

  /// Formation grid — har 2 item (ek row) ke niche hybrid native ad.
  List<Widget> _buildFormationGrid() {
    final formations = FormationsData.formations;
    final widgets = <Widget>[];


    for (var start = 0; start < formations.length; start += _columns) {
      final rowItems = formations.skip(start).take(_columns).toList();
      final isLastRow = start + _columns >= formations.length;

      widgets.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < _columns; i++) ...[
              if (i > 0) SizedBox(width: _gridGap.w),
              Expanded(
                child: i < rowItems.length
                    ? AspectRatio(
                        aspectRatio: 0.82,
                        child: _FormationCard(
                          formation: rowItems[i],
                          onTap: () => controller.onFormationTap(rowItems[i]),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ],
        ),
      );

      if (isLastRow) break;

      widgets.add(Spacing.height(_gridGap));

      // ── Hybrid native ad after every 2 items ───────────────────────────
      if ((start + _columns) % _adEveryItems == 0) {
        widgets.add(
          const HybridNativeAdWidget(
            adKey: 'teams',
            smallHeight: 70,
            height: 130,
          ),
        );
        widgets.add(Spacing.height(_gridGap));
      }
    }

    return widgets;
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
                  title: AppTexts.teams,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                  trailing: GradientBorderCard(
                    isHeaderBar: true,
                    borderRadius: 10,
                    padding: EdgeInsets.all(8.w),
                    onTap: controller.onBookmarkTap,
                    child: Icon(
                      Icons.bookmark_border_rounded,
                      color: AppColors.whiteColor,
                      size: 18.sp,
                    ),
                  ),
                ),
                Spacing.height(AppDimensions.marginMedium),
                HybridNativeAdWidget(
                  adKey: 'onboarding',
                  smallHeight: 100,
                  height: 130,
                ),
                Spacing.height(AppDimensions.paddingXMedium),
                ..._buildFormationGrid(),
                Spacing.height(AppDimensions.marginMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FormationCard extends StatelessWidget {
  final FormationModel formation;
  final VoidCallback? onTap;

  const _FormationCard({required this.formation, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      borderRadius: 18,
      padding: EdgeInsets.all(10.w),
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          color: const Color(0xFF1B5E20),
          child: Stack(
            children: [
              CustomPaint(painter: _PitchPainter()),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CommonText(
                      text: formation.name,
                      fontSize: AppFontSizes.fontSmall,
                      fontWeight: AppFontWeights.semiBold,
                      color: AppColors.whiteColor,
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                    const Spacer(),
                  ],
                ),
              ),
              _Dots(formation: formation),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  final FormationModel formation;

  const _Dots({required this.formation});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;

        return Stack(
          children: formation.spots.map((s) {
            final color = s.id.startsWith('F')
                ? const Color(0xFFD32F2F)
                : s.id.startsWith('M')
                    ? const Color(0xFFFBC02D)
                    : const Color(0xFF1976D2);

            return Positioned(
              left: s.offset.dx * w - 14.w,
              top: s.offset.dy * h - 14.w,
              child: Container(
                width: 28.w,
                height: 28.w,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.25),
                    width: 1.2,
                  ),
                ),
                child: Center(
                  child: Text(
                    s.label,
                    style: TextStyle(
                      fontSize: 9.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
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

    final rect = Rect.fromLTWH(6, 6, size.width - 12, size.height - 12);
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
