import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'app_colors.dart';

class Constant {
  showCommonSnackBar({required String message, bool isError = false}) {
    Get.snackbar(
      "",
      message,
      titleText: SizedBox(),
      backgroundColor: isError ? AppColors.redColor : AppColors.greenColor,
      colorText: AppColors.whiteColor,
      snackPosition: SnackPosition.TOP,
      margin: EdgeInsets.only(bottom: 30.h, left: 16.w, right: 16.w),
      duration: Duration(seconds: 2),
    );
  }
}
