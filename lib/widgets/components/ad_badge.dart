import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_text.dart';


class AdBadge extends StatelessWidget {
  const AdBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.adBadgeRed,
        borderRadius: BorderRadius.circular(2.r),
      ),
      child: CommonText(
        text: 'AD',
        fontSize: AppFontSizes.fontNenoSmall - 2.sp,
        fontWeight: AppFontWeights.bold,
        color: AppColors.whiteColor,
      ),
    );
  }
}
