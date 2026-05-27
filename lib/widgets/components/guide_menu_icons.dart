import 'package:coin_calc/widgets/components/tips_menu_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';


class GuideMenuIcons {
  static Widget beginnerGuide() => TipsMenuIcons.beginnerTips();

  static Widget advancedGuide() => _iconBox(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.rocket_launch, color: AppColors.purpleAccent, size: 22.sp),
            Icon(Icons.bar_chart, color: Colors.lightBlue, size: 20.sp),
          ],
        ),
      );

  static Widget tutorialGuide() => _iconBox(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school, color: Colors.lightBlue, size: 22.sp),
            Icon(Icons.play_circle_fill, color: AppColors.cyanAccent, size: 20.sp),
          ],
        ),
      );

  static Widget _iconBox({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: AppColors.cardDark,
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}
