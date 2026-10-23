import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/spin_wheel/spin_wheel_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../../utils/app_texts.dart';
import '../../widgets/common_text.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/spacing_widget.dart';

class SpinWheelScreen extends GetView<SpinWheelController> {
  const SpinWheelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdOnBackWrapper(
      child: Scaffold(
        backgroundColor: AppColors.scaffoldDark,
        bottomNavigationBar: const SafeArea(
          top: false,
          child: HybridBannerAdWidget(),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMedium,
              vertical: AppDimensions.paddingSmall,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DarkScreenHeader(
                  title: AppTexts.spinWheel,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.paddingLarge),
                Align(
                  alignment: Alignment.center,
                  child: GradientBorderCard(
                    borderRadius: 14,
                    padding:
                        EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
                    onTap: () => Get.dialog(
                      const _RedeemCodesDialog(),
                      barrierColor: Colors.transparent,
                    ),
                    child: Obx(
                      () => Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.monetization_on,
                            color: AppColors.coinYellow,
                            size: 28.sp,
                          ),
                          SizedBox(width: 12.w),
                          CommonText(
                            text: controller.coins.value.toString(),
                            fontSize: AppFontSizes.fontXLarge26,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.whiteColor,
                            softWrap: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Spacing.height(AppDimensions.paddingLarge),
                Expanded(
                  child: Center(
                    child: _SpinWheel(segments: controller.segments),
                  ),
                ),
                HybridNativeAdWidget(
                  adKey: 'onboarding_player_style',
                  smallHeight: 100,
                  height: 130,
                ),
                Spacing.height(AppDimensions.paddingMedium),
                Obx(
                  () => _GradientActionButton(
                    text: controller.actionButtonText,
                    onTap: controller.isSpinning.value || !controller.canSpin
                        ? null
                        : controller.onSpinNowTap,
                  ),
                ),
                Spacing.height(AppDimensions.marginSmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GradientActionButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const _GradientActionButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22.r),
        child: Ink(
          height: 52.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.r),
            gradient: LinearGradient(
              colors: [
                AppColors.cyanAccent.withValues(alpha: enabled ? 1 : 0.45),
                AppColors.purpleAccent.withValues(alpha: enabled ? 1 : 0.45),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: Center(
            child: CommonText(
              text: text,
              fontSize: AppFontSizes.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.whiteColor,
              softWrap: true,
            ),
          ),
        ),
      ),
    );
  }
}

class _RedeemCodesDialog extends GetView<SpinWheelController> {
  const _RedeemCodesDialog();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: GradientBorderCard(
            borderRadius: 18,
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
            child: Stack(
              children: [
                Positioned(
                  right: 0,
                  top: 0,
                  child: InkWell(
                    onTap: () => Get.back(),
                    borderRadius: BorderRadius.circular(18.r),
                    child: Container(
                      width: 36.w,
                      height: 36.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18.r),
                        border: Border.all(color: AppColors.whiteColor, width: 1.2),
                      ),
                      child: Icon(Icons.close, color: AppColors.whiteColor, size: 18.sp),
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CommonText(
                      text: AppTexts.redeemCodes,
                      fontSize: AppFontSizes.fontXLarge,
                      fontWeight: AppFontWeights.semiBold,
                      color: AppColors.cyanAccent,
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                    Spacing.height(12),
                    CommonText(
                      text: AppTexts.redeemCodesDesc,
                      fontSize: AppFontSizes.fontMedium,
                      fontWeight: AppFontWeights.normal,
                      color: AppColors.whiteColor.withValues(alpha: 0.85),
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                    Spacing.height(18),
                    Obx(() {
                      final unlocked = controller.coins.value >= 100;
                      return GradientBorderCard(
                        borderRadius: 16,
                        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Opacity(
                              opacity: unlocked ? 1 : 0.15,
                              child: CommonText(
                                text: AppTexts.redeemCodeValue,
                                fontSize: AppFontSizes.fontXMedium,
                                fontWeight: AppFontWeights.semiBold,
                                color: AppColors.whiteColor,
                                textAlign: TextAlign.center,
                                softWrap: true,
                              ),
                            ),
                            Icon(
                              unlocked ? Icons.lock_open_rounded : Icons.lock_rounded,
                              color: AppColors.cyanAccent,
                              size: 34.sp,
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SpinWheel extends GetView<SpinWheelController> {
  final List<String> segments;

  const _SpinWheel({required this.segments});

  @override
  Widget build(BuildContext context) {
    final size = 320.w;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [

          /// ROTATING WHEEL
          Obx(
                () => AnimatedRotation(
              turns: controller.rotationAngle.value / (2 * pi),
              duration: const Duration(seconds: 4),
              curve: Curves.easeOutQuart,
              child: CustomPaint(
                size: Size(size, size),
                painter: _SpinWheelPainter(
                  segments: segments,
                ),
              ),
            ),
          ),

          /// CENTER DOT
          Container(
            width: 20.w,
            height: 20.w,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),

          /// POINTER
          Positioned(
            top: 6.h,
            child: CustomPaint(
              size: Size(40.w, 28.h),
              painter: _PointerPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _PointerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(0, size.height)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SpinWheelPainter extends CustomPainter {
  final List<String> segments;

  _SpinWheelPainter({required this.segments});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final rect = Rect.fromCircle(center: center, radius: radius - 14.w);

    final fill = Paint()..style = PaintingStyle.fill;
    final sweep = 2 * pi / segments.length;
    var start = -pi / 2 - sweep / 2;

    for (var i = 0; i < segments.length; i++) {
      fill.color = i.isEven ? const Color(0xFFB85CFF) : const Color(0xFFD487FF);
      canvas.drawArc(rect, start, sweep, true, fill);
      _drawLabel(canvas, size, center, rect, start + sweep / 2, segments[i]);
      start += sweep;
    }

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF3A3A3A)
      ..strokeWidth = 18.w;
    canvas.drawCircle(center, radius - 9.w, ring);

    final inner = Paint()
      ..style = PaintingStyle.stroke
      ..color = Colors.white
      ..strokeWidth = 3.w;
    canvas.drawCircle(center, rect.width / 2, inner);
  }

  void _drawLabel(Canvas canvas, Size size, Offset center, Rect rect, double angle, String label) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: label,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16.sp,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    )..layout();

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    canvas.translate(0, -rect.width * 0.28);
    canvas.rotate(pi / 2);
    textPainter.paint(
      canvas,
      Offset(-textPainter.width / 2, -textPainter.height / 2),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SpinWheelPainter oldDelegate) {
    return oldDelegate.segments != segments;
  }
}
