import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../ads/hybrid_native_ad_widget.dart';
import '../../../controller/onboarding/onboarding_controller.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_font_sizes.dart';
import '../../../utils/app_font_weights.dart';
import '../../../widgets/common_text.dart';
import 'onboarding_ad_banner.dart';

class PlayerInterestPage extends GetView<OnboardingController> {
  const PlayerInterestPage({super.key});

  /// Full-width native ad after every 2 items (2-column grid → 1 row).
  static const int _columns = 2;
  static const int _itemsPerChunk = 2;

  Widget _buildPlayerGrid() {
    final players = controller.players;
    final chunkCount = (players.length / _itemsPerChunk).ceil();

    return CustomScrollView(
      slivers: [
        for (int chunk = 0; chunk < chunkCount; chunk++) ...[
          SliverPadding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _columns,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
                childAspectRatio: 0.75,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, indexInChunk) {
                  final player =
                      players[chunk * _itemsPerChunk + indexInChunk];
                  final name = player['name']!;
                  final image = player['image']!;

                  return Obx(
                    () {
                      final isSelected = controller.isPlayerSelected(name);
                      return _PlayerCard(
                        name: name,
                        imagePath: image,
                        isSelected: isSelected,
                        onTap: () => controller.togglePlayer(name),
                      );
                    },
                  );
                },
                childCount: (chunk + 1) * _itemsPerChunk <= players.length
                    ? _itemsPerChunk
                    : players.length - chunk * _itemsPerChunk,
              ),
            ),
          ),

          // ── Hybrid native ad after every 2 items ──────────────────────
          SliverPadding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
            sliver: const SliverToBoxAdapter(
              child: HybridNativeAdWidget(
                adKey: 'onboarding_player_interest',
                smallHeight: 70,
                height: 130,
              ),
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h),
          child: Center(
            child: CommonText(
              text: 'Choose Your Interest',
              fontSize: AppFontSizes.fontLarge,
              fontWeight: AppFontWeights.bold,
              color: AppColors.whiteColor,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const OnboardingAdBanner(),

        SizedBox(height: 12.h),
        Expanded(child: _buildPlayerGrid()),
        SizedBox(height: 8.h),
      ],
    );
  }
}

class _PlayerCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const _PlayerCard({
    required this.name,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: isSelected
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF00C2FF), Color(0xFF8B5CF6)],
                )
              : const LinearGradient(
                  colors: [Color(0xFF8B5CF6), Color(0xFF00C2FF)],
                ),
        ),
        child: Padding(
          padding: EdgeInsets.all(1.5.w), // border thickness
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15.r),
            child: Column(
              children: [
                // ── Player Image ───────────────────────────────────────
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: _PlayerImage(imagePath: imagePath, name: name),
                      ),
                      Positioned(
                        top: 8.h,
                        right: 8.w,
                        child: _SelectionCircle(isSelected: isSelected),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  color: const Color(0xFF0D1220),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: Center(
                    child: CommonText(
                      text: name,
                      fontSize: AppFontSizes.fontMedium,
                      fontWeight: AppFontWeights.semiBold,
                      color: AppColors.whiteColor,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PlayerImage extends StatelessWidget {
  final String imagePath;
  final String name;

  const _PlayerImage({required this.imagePath, required this.name});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imagePath,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) {
        return Container(
          color: const Color(0xFF141B2D),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.sports_soccer,
                    color: Colors.white38, size: 40.sp),
                SizedBox(height: 6.h),
                CommonText(
                  text: name,
                  fontSize: AppFontSizes.fontNenoSmall,
                  fontWeight: AppFontWeights.normal,
                  color: Colors.white38,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SelectionCircle extends StatelessWidget {
  final bool isSelected;

  const _SelectionCircle({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 22.w,
      height: 22.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? const Color(0xFF00C2FF) : Colors.transparent,
        border: Border.all(
          color: isSelected ? const Color(0xFF00C2FF) : Colors.white54,
          width: 2.w,
        ),
      ),
      child: isSelected
          ? Icon(Icons.check, color: AppColors.whiteColor, size: 13.sp)
          : null,
    );
  }
}