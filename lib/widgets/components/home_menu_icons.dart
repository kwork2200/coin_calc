import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';

class HomeMenuIcons {
  static Widget scratchCard() => _IconBox(
        gradient: [const Color(0xFF2E7D32), const Color(0xFF66BB6A)],
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.confirmation_number, color: Colors.white, size: 28.sp),
            Positioned(
              right: 2,
              bottom: 2,
              child: Icon(Icons.monetization_on, color: AppColors.coinYellow, size: 16.sp),
            ),
          ],
        ),
      );

  static Widget teams() => _IconBox(
        gradient: [const Color(0xFFC62828), const Color(0xFFE53935)],
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            3,
            (i) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              child: Icon(Icons.person, color: Colors.white, size: 22.sp),
            ),
          ),
        ),
      );

  static Widget quiz() => _IconBox(
        gradient: [const Color(0xFF1565C0), const Color(0xFF42A5F5)],
        child: Wrap(
          spacing: 4.w,
          runSpacing: 4.h,
          alignment: WrapAlignment.center,
          children: [
            _letterBox('A', const Color(0xFFFF9800)),
            _letterBox('B', const Color(0xFF2196F3)),
            _letterBox('C', const Color(0xFFFFEB3B), textColor: Colors.black),
            Container(
              width: 22.w,
              height: 22.w,
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Icon(Icons.check, color: Colors.white, size: 14.sp),
            ),
          ],
        ),
      );

  static Widget calculator() => _IconBox(
        gradient: [const Color(0xFF0277BD), const Color(0xFF4FC3F7)],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 36.w,
              height: 14.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Text(
                '200',
                style: TextStyle(color: Colors.white, fontSize: 8.sp, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 4.h),
            Icon(Icons.calculate, color: Colors.white, size: 24.sp),
          ],
        ),
      );

  static Widget players() => _IconBox(
        gradient: [const Color(0xFFC62828), const Color(0xFFEF5350)],
        child: Icon(Icons.sports_soccer, color: Colors.white, size: 32.sp),
      );

  static Widget settings() => _IconBox(
        gradient: [const Color(0xFF1565C0), const Color(0xFF42A5F5)],
        child: Icon(Icons.settings, color: Colors.white, size: 32.sp),
      );

  static Widget beginnerGuide() => _IconBox(
        gradient: [const Color(0xFF5D4037), const Color(0xFF8D6E63)],
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.menu_book, color: Colors.white, size: 30.sp),
            Positioned(
              right: 4,
              top: 4,
              child: Container(
                width: 16.w,
                height: 16.w,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFC107),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.info, color: Colors.black, size: 10.sp),
              ),
            ),
          ],
        ),
      );

  static Widget tipsTricks() => _IconBox(
        gradient: [const Color(0xFF0277BD), const Color(0xFF4FC3F7)],
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, color: Colors.white, size: 22.sp),
            Icon(Icons.chat_bubble, color: const Color(0xFF81D4FA), size: 18.sp),
            Icon(Icons.person_outline, color: Colors.white70, size: 22.sp),
          ],
        ),
      );

  static Widget spinWheel() => _IconBox(
        gradient: [const Color(0xFF6A1B9A), const Color(0xFFAB47BC)],
        child: Icon(Icons.casino, color: Colors.white, size: 32.sp),
      );

  static Widget _letterBox(String letter, Color bg, {Color textColor = Colors.white}) {
    return Container(
      width: 22.w,
      height: 22.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Text(
        letter,
        style: TextStyle(
          color: textColor,
          fontSize: 11.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _IconBox extends StatelessWidget {
  final List<Color> gradient;
  final Widget child;

  const _IconBox({required this.gradient, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        gradient: LinearGradient(colors: gradient),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}
