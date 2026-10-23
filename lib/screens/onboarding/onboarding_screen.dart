import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/interstitial_ad_manager.dart';
import '../../controller/onboarding/onboarding_controller.dart';
import 'widgets/player_country_page.dart';
import 'widgets/player_interest_page.dart';
import 'widgets/player_style_page.dart';

class OnboardingScreen extends GetView<OnboardingController> {
  const OnboardingScreen({super.key});

  /// Show an interstitial ad (if available) before moving to the next page.
  Future<void> _handleNext() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    controller.next();
  }

  @override
  Widget build(BuildContext context) {
    return AdOnBackWrapper(
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0E1A),
        body: SafeArea(
          child: Column(
            children: [
              // ── PageView (fills remaining space) ──────────────────────────
              Expanded(
                child: PageView(
                  controller: controller.pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    PlayerStylePage(),
                    PlayerInterestPage(),
                    PlayerCountryPage(),
                  ],
                ),
              ),

              // ── Next button ───────────────────────────────────────────────
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                child: Obx(
                      () => _NextButton(
                    enabled: controller.canProceed,
                    onTap: _handleNext,
                  ),
                ),
              ),
              const HybridBannerAdWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Reusable Next Button ─────────────────────────────────────────────────────

class _NextButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onTap;

  const _NextButton({required this.enabled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: AnimatedOpacity(
        opacity: enabled ? 1.0 : 0.5,
        duration: const Duration(milliseconds: 200),
        child: Container(
          height: 56.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32.r),
            gradient: const LinearGradient(
              colors: [Color(0xFF00C2FF), Color(0xFF8B5CF6)],
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 24.w),
                child: Text(
                  'Next',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.white,
                    size: 26.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}