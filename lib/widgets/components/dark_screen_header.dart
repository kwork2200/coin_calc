import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_text.dart';

import 'gradient_border_card.dart';

class DarkScreenHeader extends StatelessWidget {
  final String title;
  final bool isHeaderBar;
  final VoidCallback? onBack;
  final Widget? trailing;

  const DarkScreenHeader({
    super.key,
    required this.title,
    this.onBack,
    this.isHeaderBar = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GradientBorderCard(
          isHeaderBar:isHeaderBar,
          borderRadius: 10,
          padding: EdgeInsets.all(8.w),
          onTap: onBack ?? () => Get.back(),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.whiteColor,
            size: 18.sp,
          ),
        ),
        Expanded(
          child: CommonText(
            text: title,
            fontSize: AppFontSizes.fontLarge,
            fontWeight: AppFontWeights.bold,
            color: AppColors.whiteColor,
            textAlign: TextAlign.center,
            softWrap: true,
          ),
        ),
        trailing ?? SizedBox(width: 44.w),
      ],
    );
  }
}
