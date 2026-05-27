import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_text.dart';

class HomeScreenHeader extends StatelessWidget {
  final String title;

  const HomeScreenHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CommonText(
          text: title,
          fontSize: AppFontSizes.fontLarge,
          fontWeight: AppFontWeights.bold,
          color: AppColors.whiteColor,
          textAlign: TextAlign.center,
          softWrap: true,
        ),
        SizedBox(height: 8.h),
        SizedBox(
          width: 120.w,
          height: 20.h,
          child: CustomPaint(painter: _ArcPainter()),
        ),
      ],
    );
  }
}

class _ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..shader = const LinearGradient(
        colors: [AppColors.purpleAccent, AppColors.cyanAccent],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path1 = Path()
      ..moveTo(size.width * 0.1, size.height * 0.7)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.1,
        size.width * 0.9,
        size.height * 0.7,
      );

    final path2 = Path()
      ..moveTo(size.width * 0.2, size.height * 0.85)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.35,
        size.width * 0.8,
        size.height * 0.85,
      );

    canvas.drawPath(path1, paint);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
