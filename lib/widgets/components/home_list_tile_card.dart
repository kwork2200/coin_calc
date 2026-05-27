import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_text.dart';
import 'gradient_border_card.dart';

class HomeListTileCard extends StatelessWidget {
  final String title;
  final Widget leading;
  final VoidCallback? onTap;

  const HomeListTileCard({
    super.key,
    required this.title,
    required this.leading,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      child: Row(
        children: [
          SizedBox(width: 48.w, height: 48.w, child: leading),
          SizedBox(width: 12.w),
          Expanded(
            child: CommonText(
              text: title,
              fontSize: AppFontSizes.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.whiteColor,
              softWrap: true,
            ),
          ),
          Container(
            width: 32.w,
            height: 32.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: AppColors.whiteColor,
                width: 1.5.w,
              ),
            ),
            child: Icon(
              Icons.chevron_right,
              color: AppColors.whiteColor,
              size: 20.sp,
            ),
          ),
        ],
      ),
    );
  }
}
