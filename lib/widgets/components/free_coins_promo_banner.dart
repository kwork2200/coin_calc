import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_text.dart';
import 'gradient_border_card.dart';


class FreeCoinsPromoBanner extends StatelessWidget {
  final String title;
  final String redeemNow;
  final VoidCallback? onRedeemTap;
  final VoidCallback? onTopRedeemTap;

  const FreeCoinsPromoBanner({
    super.key,
    required this.title,
    required this.redeemNow,
    this.onRedeemTap,
    this.onTopRedeemTap,
  });

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      padding: EdgeInsets.zero,
      child: Container(
        height: 160.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          gradient: const LinearGradient(
            colors: [Color(0xFF1A237E), Color(0xFF4A148C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 10.h,
              right: 10.w,
              child: GestureDetector(
                onTap: onTopRedeemTap,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00897B),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CommonText(
                        text: redeemNow,
                        fontSize: AppFontSizes.fontNenoSmall,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.whiteColor,
                      ),
                      Icon(Icons.chevron_right, color: Colors.white, size: 14.sp),
                    ],
                  ),
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                      (_) => Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: Icon(
                          Icons.monetization_on,
                          color: AppColors.coinYellow,
                          size: 36.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  CommonText(
                    text: title,
                    fontSize: AppFontSizes.fontXLarge26,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.coinYellow,
                    fontStyle: FontStyle.italic,
                    textAlign: TextAlign.center,
                    softWrap: true,
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 12.h,
              left: 0,
              right: 0,
              child: Center(
                child: Material(
                  color: const Color(0xFFFFF8E1),
                  borderRadius: BorderRadius.circular(20.r),
                  child: InkWell(
                    onTap: onRedeemTap,
                    borderRadius: BorderRadius.circular(20.r),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                      child: CommonText(
                        text: redeemNow,
                        fontSize: AppFontSizes.fontSmall,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
