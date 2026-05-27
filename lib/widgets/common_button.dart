
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/app_colors.dart';
import '../utils/app_font_sizes.dart';
import '../utils/app_font_weights.dart';
import 'common_text.dart';

class CommonButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isEnabled;
  final double? height;
  final double? width;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;

  const CommonButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isEnabled = true,
    this.height,
    this.width,
    this.fontSize,
    this.fontWeight,
    this.icon,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height ?? 35.h,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : () => {},
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? (isEnabled ? AppColors.themeColor : AppColors.disableButtonColor),
          disabledBackgroundColor: AppColors.disableButtonColor,
          side: borderColor != null ? BorderSide(
            color: borderColor!,
            width: 1.5,
          ) : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.r),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonText(
              text: text,
              fontSize: fontSize ?? AppFontSizes.fontMedium,
              fontWeight: fontWeight ?? AppFontWeights.bold,
              color: textColor ?? AppColors.whiteColor,
            ),
            if (icon != null) ...[
              SizedBox(width: 8.w),
              icon!,
            ],
          ],
        ),
      ),
    );
  }
}