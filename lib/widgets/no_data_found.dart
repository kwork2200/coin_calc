
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_font_sizes.dart';
import '../utils/app_font_weights.dart';
import 'common_text.dart';

class NoDataFound extends StatelessWidget {
  final String message;

  const NoDataFound({super.key, required this.message,});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CommonText(
        text: message,
        fontSize: AppFontSizes.fontMedium,
        color: AppColors.greyColor,
        fontWeight: AppFontWeights.medium,
        textAlign: TextAlign.center,
      ),
    );
  }
}
