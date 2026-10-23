import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../controller/beginner_guide/beginner_guide_controller.dart';
import '../../services/remote_config_service.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_text.dart';
import 'ad_badge.dart';

class AdBannerStrip extends StatelessWidget {
  final String text;

  const AdBannerStrip({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final url = RemoteConfigService.instance.appUrl;
        final uri = Uri.parse(url);
        // if (await canLaunchUrl(uri)) {
        // await launchUrl(uri, mode: LaunchMode.externalApplication);
        // }
      },
      child: Container(
        height: 40.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          gradient: const LinearGradient(
            colors: [AppColors.cyanAccent, AppColors.purpleAccent],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Stack(
          children: [
            Positioned(top: 0, left: 0, child: const AdBadge()),

            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: CommonText(
                  text: text,
                  fontSize: AppFontSizes.fontSmall,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.whiteColor,
                  textAlign: TextAlign.center,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
