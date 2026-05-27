import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';

class CalculatorMenuIcons {
  static Widget gpCalculator() => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              3,
              (_) => Icon(Icons.monetization_on, color: AppColors.coinYellow, size: 20.sp),
            ),
          ),
          SizedBox(height: 6.h),
          Icon(Icons.sports_esports, color: Colors.white, size: 36.sp),
        ],
      );

  static Widget coinCalculator() => Icon(
        Icons.monetization_on,
        color: AppColors.coinYellow,
        size: 52.sp,
      );

  static Widget convertCoins() => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.payments, color: const Color(0xFF4CAF50), size: 32.sp),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Column(
              children: [
                Icon(Icons.sync, color: AppColors.cyanAccent, size: 18.sp),
                Icon(Icons.sync, color: AppColors.purpleAccent, size: 18.sp),
              ],
            ),
          ),
          Icon(Icons.attach_money, color: const Color(0xFFFF9800), size: 32.sp),
        ],
      );
}
