import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Placeholder ad banner — swap the content for a real ad SDK widget.
class OnboardingAdBanner extends StatelessWidget {
  const OnboardingAdBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          height: 90.h,
          color: const Color(0xFF00BCD4),
          child: Row(
            children: [
              // ── Ad label ────────────────────────────────────────────────
              Container(
                margin: EdgeInsets.only(left: 8.w, top: 8.h),
                padding:
                EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(4.r),
                ),
                alignment: Alignment.topLeft,
                child: Text(
                  'Ad',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // ── Ad copy ──────────────────────────────────────────────────
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Get Daily Coin',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Complete Quiz and Get 500000+ Coin.',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Placeholder image area ────────────────────────────────────
              Container(
                width: 100.w,
                color: Colors.black26,
                child: Icon(
                  Icons.sports_soccer,
                  color: Colors.white54,
                  size: 36.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}