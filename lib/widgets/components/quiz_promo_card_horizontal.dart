import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_button.dart';
import '../common_text.dart';
import 'ad_badge.dart';

class QuizPromoCardHorizontal extends StatelessWidget {
  final String title;
  final String description;
  final String promoText;
  final String buttonText;
  final VoidCallback? onTap;

  const QuizPromoCardHorizontal({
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
      padding: EdgeInsets.all(12.w),
      child: Stack(
        children: [
          const Positioned(top: 0, left: 0, child: AdBadge()),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 110.w,
                height: 100.h,
                margin: EdgeInsets.only(top: 16.h),
                decoration: BoxDecoration(
                  color: AppColors.promoBlue,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        3,
                        (_) => Icon(
                          Icons.monetization_on,
                          color: AppColors.coinYellow,
                          size: 18.sp,
                        ),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    CommonText(
                      text: promoText,
                      fontSize: AppFontSizes.fontSmall,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.coinYellow,
                      fontStyle: FontStyle.italic,
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: 16.h),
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
                      SizedBox(height: 8.h),
                      CommonButton(
                        text: buttonText,
                        onPressed: onTap,
                        height: 36.h,
                        width: double.infinity,
                        backgroundColor: AppColors.adPurple,
                        fontSize: AppFontSizes.fontSmall,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
