import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../ads/hybrid_native_ad_widget.dart';
import '../../../controller/onboarding/onboarding_controller.dart';
import 'onboarding_ad_banner.dart';

class PlayerStylePage extends GetView<OnboardingController> {
  const PlayerStylePage({super.key});

  /// Insert one hybrid native ad after every 2 items.
  static const int _adEveryItems = 2;
  static const int _itemsPerGroup = _adEveryItems + 1;

  int get _adCount => controller.playerStyles.length ~/ _adEveryItems;

  bool _isAdSlot(int index) =>
      (index + 1) % _itemsPerGroup == 0 &&
      (index ~/ _itemsPerGroup) < _adCount;

  int _itemIndex(int index) => index - (index ~/ _itemsPerGroup);

  @override
  Widget build(BuildContext context) {
    final totalCount = controller.playerStyles.length + _adCount;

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

        // ── Style List (with native ads) ──────────────────────────────────
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: totalCount,
            itemBuilder: (context, index) {
              // ── Hybrid native ad slot ──────────────────────────────────
              if (_isAdSlot(index)) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: const HybridNativeAdWidget(
                    adKey: 'onboarding_player_style',
                    smallHeight: 70,
                    height: 130,
                  ),
                );
              }

              final style = controller.playerStyles[_itemIndex(index)];

              return Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Obx(
                  () {
                    final isSelected = controller.selectedStyle.value == style;
                    return _StyleTile(
                      label: style,
                      isSelected: isSelected,
                      onTap: () => controller.selectStyle(style),
                    );
                  },
                ),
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