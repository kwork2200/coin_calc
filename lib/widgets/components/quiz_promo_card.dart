import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_button.dart';
import '../common_text.dart';
import 'ad_badge.dart';


class QuizPromoCard extends StatelessWidget {
  final String title;
  final String description;
  final String promoText;
  final String buttonText;
  final VoidCallback? onTap;

  const QuizPromoCard({
    super.key,
    required this.title,
    required this.description,
    required this.promoText,
    required this.buttonText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      padding: EdgeInsets.all(14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.monetization_on, color: AppColors.coinYellow, size: 22.sp),
              SizedBox(width: 6.w),
              const AdBadge(),
              SizedBox(width: 6.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: title,
                      fontSize: AppFontSizes.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blackColor,
                      softWrap: true,
                    ),
                    SizedBox(height: 4.h),
                    CommonText(
                      text: description,
                      fontSize: AppFontSizes.fontSmall,
                      color: AppColors.greyColor,
                      softWrap: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Container(
            height: 90.h,
            decoration: BoxDecoration(
              color: AppColors.promoBlue,
              borderRadius: BorderRadius.circular(12.r),
            ),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    3,
                    (_) => Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Icon(
                        Icons.monetization_on,
                        color: AppColors.coinYellow,
                        size: 28.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 6.h),
                CommonText(
                  text: promoText,
                  fontSize: AppFontSizes.fontLarge,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.coinYellow,
                  fontStyle: FontStyle.italic,
                  textAlign: TextAlign.center,
                  softWrap: true,
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          CommonButton(
            text: buttonText,
            onPressed: onTap,
            height: 44.h,
            width: double.infinity,
            backgroundColor: AppColors.adPurple,
            fontSize: AppFontSizes.fontXMedium,
          ),
        ],
      ),
    );
  }
}

