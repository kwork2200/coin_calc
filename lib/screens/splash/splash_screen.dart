import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/splash/splash_controller.dart';
import '../../utils/app_images.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // App icon with fade + scale
                    FadeTransition(
                      opacity: controller.logoFade,
                      child: ScaleTransition(
                        scale: controller.logoScale,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(28.r),
                          child: Image.asset(
                            AppImages.splashLogo,
                            width: 160.w,
                            height: 160.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 28.h),

                    // App name text
                    Obx(() {
                      if (!controller.showText.value) {
                        return const SizedBox.shrink();
                      }
                      return AnimatedBuilder(
                        animation: controller.textController,
                        builder: (context, child) {
                          return Opacity(
                            opacity: controller.textFade.value,
                            child: Transform.translate(
                              offset: Offset(0, controller.textSlide.value),
                              child: child,
                            ),
                          );
                        },
                        child: Text(
                          'Coin Calc for eFootball',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.3,
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            // Bottom loading dots
            Padding(
              padding: EdgeInsets.only(bottom: 40.h),
              child: AnimatedBuilder(
                animation: controller.dotController,
                builder: (context, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _Dot(opacity: controller.dot1.value),
                      SizedBox(width: 8.w),
                      _Dot(opacity: controller.dot2.value),
                      SizedBox(width: 8.w),
                      _Dot(opacity: controller.dot3.value),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final double opacity;

  const _Dot({required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Container(
        width: 10.w,
        height: 10.w,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
