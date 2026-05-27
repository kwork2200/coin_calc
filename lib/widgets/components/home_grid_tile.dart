import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_text.dart';
import 'gradient_border_card.dart';


class HomeGridTile extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback? onTap;

  const HomeGridTile({
    super.key,
    required this.label,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      onTap: onTap,
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 56.h, child: icon),
          SizedBox(height: 10.h),
          CommonText(
            text: label,
            fontSize: AppFontSizes.fontMedium,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.whiteColor,
            textAlign: TextAlign.center,
            softWrap: true,
          ),
        ],
      ),
    );
  }
}
