import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../controller/onboarding/onboarding_controller.dart';
import 'onboarding_ad_banner.dart';

class PlayerCountryPage extends GetView<OnboardingController> {
  const PlayerCountryPage({super.key});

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
              'Choose Player Country',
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

        // ── Country List ──────────────────────────────────────────────────
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: controller.countries.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final country = controller.countries[index];
              final name = country['name'] as String;
              final emoji = country['emoji'] as String;
              final colors = country['colors'] as List<Color>;

              return Obx(
                () {
                  final isSelected = controller.selectedCountry.value == name;
                  return _CountryTile(
                    name: name,
                    emoji: emoji,
                    flagColors: colors,
                    isSelected: isSelected,
                    onTap: () => controller.selectCountry(name),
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

// ── Country Tile ─────────────────────────────────────────────────────────────

class _CountryTile extends StatelessWidget {
  final String name;
  final String emoji;
  final List<Color> flagColors;
  final bool isSelected;
  final VoidCallback onTap;

  const _CountryTile({
    required this.name,
    required this.emoji,
    required this.flagColors,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32.r),
          color: const Color(0xFF0D1220),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF00C2FF)
                : const Color(0xFF8B5CF6),
            width: isSelected ? 2 : 1.5,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              // ── Flag Widget ─────────────────────────────────────────
              _FlagWidget(colors: flagColors, emoji: emoji),

              SizedBox(width: 14.w),

              // ── Country Name ────────────────────────────────────────
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              // ── Radio Indicator ─────────────────────────────────────
              _RadioIndicator(isSelected: isSelected),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Flag widget using emoji + coloured stripes ────────────────────────────────

class _FlagWidget extends StatelessWidget {
  final List<Color> colors;
  final String emoji;

  const _FlagWidget({required this.colors, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6.r),
      child: SizedBox(
        width: 40.w,
        height: 28.h,
        child: Stack(
          children: [
            // Stripe background
            Row(
              children: colors.map((c) {
                return Expanded(
                  child: Container(color: c),
                );
              }).toList(),
            ),
            // Emoji overlay (adds detail)
            Center(
              child: Text(emoji, style: TextStyle(fontSize: 18.sp)),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Radio indicator circle ────────────────────────────────────────────────────

class _RadioIndicator extends StatelessWidget {
  final bool isSelected;

  const _RadioIndicator({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24.w,
      height: 24.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? const Color(0xFF00C2FF) : Colors.transparent,
        border: Border.all(
          color: isSelected ? const Color(0xFF00C2FF) : Colors.white38,
          width: 2,
        ),
      ),
      child: isSelected
          ? Icon(Icons.circle, color: Colors.white, size: 10.sp)
          : null,
    );
  }
}