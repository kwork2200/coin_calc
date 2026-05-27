import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';

class GradientBorderCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final bool isHeaderBar;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const GradientBorderCard({
    super.key,
    required this.child,
    this.borderRadius = 16,
    this.padding,
    this.isHeaderBar = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius.r;
    final innerRadius = (borderRadius - 1.5).r;

    final card = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: isHeaderBar ? null : const LinearGradient(
          colors: [AppColors.cyanAccent, AppColors.purpleAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: EdgeInsets.all(1.5.w),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius:isHeaderBar ? BorderRadius.circular(14.r) :  BorderRadius.circular(innerRadius),
          border:isHeaderBar ? Border.all(color: Colors.white,width: 1.5.w) :null
        ),
        padding: padding ?? EdgeInsets.all(12.w),
        child: child,
      ),
    );

    if (onTap == null) return card;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: card,
      ),
    );
  }
}
