import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';

class SearchTextField extends StatelessWidget {
  final String hintText;
  final Function(String)? onChanged;
  final TextEditingController? controller;
  final Color? hintColor;
  final Color? iconColor;
  final Color? textColor;
  final double? fontSize;
  final double? iconSize;
  final EdgeInsets? contentPadding;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final bool hidePrefixIcon;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  const SearchTextField({
    super.key,
    required this.hintText,
    this.onChanged,
    this.controller,
    this.hintColor,
    this.iconColor,
    this.textColor,
    this.fontSize,
    this.iconSize,
    this.contentPadding,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.hidePrefixIcon = false,
    this.keyboardType,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      obscureText: obscureText,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      style: TextStyle(
        fontSize: fontSize ?? AppFontSizes.fontMedium,
        color: textColor ?? Colors.white,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: fontSize ?? AppFontSizes.fontMedium,
          color: hintColor ?? AppColors.greyColor,
        ),
        prefixIcon: prefixIcon ?? (hidePrefixIcon ? null : Icon(
          Icons.search,
          color: iconColor ?? AppColors.greyColor,
          size: iconSize ?? 20.w,
        )),
        suffixIcon: suffixIcon,
        border: InputBorder.none,
        contentPadding: contentPadding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      ),
    );
  }
}
