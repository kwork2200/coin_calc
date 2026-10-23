import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_text.dart';
import 'gradient_border_card.dart';
import 'spacing_widget.dart';

/// Title + body sections ko ek hi card me dikhata hai.
/// Privacy Policy, Terms & Conditions jaise static content pages ke liye.
class InfoSectionsCard extends StatelessWidget {
  final List<Map<String, String>> sections;

  const InfoSectionsCard({super.key, required this.sections});

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < sections.length; i++) ...[
            if (i > 0) Spacing.height(14),
            CommonText(
              text: sections[i]['title']!,
              fontSize: AppFontSizes.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.coinYellow,
              softWrap: true,
            ),
            Spacing.height(6),
            CommonText(
              text: sections[i]['body']!,
              fontSize: AppFontSizes.fontXMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.whiteColor,
              softWrap: true,
              textHeight: 1.35,
            ),
          ],
        ],
      ),
    );
  }
}
