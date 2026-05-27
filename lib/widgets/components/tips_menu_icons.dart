import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';

class TipsMenuIcons {
  static Widget beginnerTips() => _iconBox(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.trending_up, color: Colors.redAccent, size: 22.sp),
            Icon(Icons.person, color: Colors.white, size: 24.sp),
          ],
        ),
      );

  static Widget attackingTips() => _iconBox(
        child: FittedBox(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.sports_mma, color: Colors.red, size: 20.sp),
              Icon(Icons.star, color: AppColors.coinYellow, size: 14.sp),
              Icon(Icons.sports_mma, color: Colors.blue, size: 20.sp),
            ],
          ),
        ),
      );

  static Widget defendingTips() => _iconBox(
        child: Icon(Icons.sports_soccer, color: Colors.lightBlue, size: 32.sp),
      );

  static Widget skillsDribbling() => _iconBox(
        child: Icon(Icons.sports_basketball, color: Colors.orange, size: 32.sp),
      );

  static Widget advancedTricks() => _iconBox(
        child: Icon(Icons.emoji_events, color: AppColors.coinYellow, size: 32.sp),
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
