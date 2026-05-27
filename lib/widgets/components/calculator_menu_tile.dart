import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_text.dart';
import 'gradient_border_card.dart';

class CalculatorMenuTile extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback? onTap;

  const CalculatorMenuTile({
    super.key,
    required this.label,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      onTap: onTap,
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 10.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 64.h, child: icon),
          SizedBox(height: 12.h),
          CommonText(
            text: label,
            fontSize: AppFontSizes.fontSmall,
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.whiteColor,
            textAlign: TextAlign.center,
            softWrap: true,
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}
