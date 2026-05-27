import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../controller/onboarding/onboarding_controller.dart';
import 'onboarding_ad_banner.dart';

class PlayerStylePage extends GetView<OnboardingController> {
  const PlayerStylePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Title ─────────────────────────────────────────────────────────
        Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h),
          child: Center(
            child: Text(
              'Choose Your Player Style',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        // ── Ad Banner ─────────────────────────────────────────────────────
        const OnboardingAdBanner(),

        SizedBox(height: 12.h),

        // ── Style List ────────────────────────────────────────────────────
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: controller.playerStyles.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final style = controller.playerStyles[index];

              return Obx(
                () {
                  final isSelected = controller.selectedStyle.value == style;
                  return _StyleTile(
                    label: style,
                    isSelected: isSelected,
                    onTap: () => controller.selectStyle(style),
                  );
                },
              );
            },
          ),
        ),

        SizedBox(height: 8.h),
      ],
    );
  }
}

// ── Single tile ──────────────────────────────────────────────────────────────

class _StyleTile extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _StyleTile({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 58.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32.r),
          gradient: isSelected
              ? const LinearGradient(
            colors: [Color(0xFF00C2FF), Color(0xFF8B5CF6)],
          )
              : null,
          color: isSelected ? null : Colors.transparent,
          border: isSelected
              ? null
              : Border.all(
            color: const Color(0xFF8B5CF6),
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              _RadioCircle(isSelected: isSelected),
            ],
          ),
        ),
      ),
    );
  }
}

class _RadioCircle extends StatelessWidget {
  final bool isSelected;

  const _RadioCircle({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24.w,
      height: 24.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? Colors.white : Colors.transparent,
        border: Border.all(
          color: isSelected ? Colors.white : const Color(0xFF8B8B8B),
          width: 2,
        ),
      ),
      child: isSelected
          ? Icon(Icons.check, color: const Color(0xFF8B5CF6), size: 14.sp)
          : null,
    );
  }
}