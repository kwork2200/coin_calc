import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ads/ad_on_back_wrapper.dart';
import '../../controller/teams/select_player_controller.dart';
import '../../models/player_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/ad_banner_strip.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/gradient_border_card.dart';
import '../../widgets/components/player_card.dart';
import '../../widgets/components/search_text_field.dart';
import '../../widgets/components/spacing_widget.dart';

class SelectPlayerScreen extends GetView<SelectPlayerController> {
  const SelectPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdOnBackWrapper(
      child: Scaffold(
        backgroundColor: AppColors.scaffoldDark,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMedium,
              vertical: AppDimensions.paddingSmall,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DarkScreenHeader(
                  title: AppTexts.selectPlayer,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.marginMedium),
                GradientBorderCard(
                  borderRadius: 18,
                  padding: EdgeInsets.zero,
                  child: SearchTextField(
                    hintText: AppTexts.selectPlayerHint,
                    onChanged: controller.onSearchChanged,
                    hintColor: Colors.white38,
                    iconColor: Colors.white38,
                    textColor: Colors.white,
                  ),
                ),
                Spacing.height(AppDimensions.marginMedium),
                const AdBannerStrip(text: AppTexts.adBannerText),
                Spacing.height(AppDimensions.marginMedium),
                Obx(() {
                  final players = controller.filteredPlayers;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12.h,
                      crossAxisSpacing: 12.w,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: players.length,
                    itemBuilder: (context, index) {
                      final p = players[index];
                      return _SelectableCard(
                        player: p,
                        isSelected: controller.selectedName.value == p.name,
                        onTap: () => controller.onPlayerTap(p),
                      );
                    },
                  );
                }),
                Spacing.height(AppDimensions.paddingXLarge40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectableCard extends StatelessWidget {
  final PlayerModel player;
  final bool isSelected;
  final VoidCallback? onTap;

  const _SelectableCard({
    required this.player,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: PlayerCard(player: player, onTap: onTap),
        ),
        Positioned(
          top: 10.h,
          right: 10.w,
          child: AnimatedOpacity(
            opacity: isSelected ? 1 : 0,
            duration: const Duration(milliseconds: 150),
            child: Container(
              width: 22.w,
              height: 22.w,
              decoration: BoxDecoration(
                color: AppColors.cyanAccent,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Icon(Icons.check, size: 14.sp, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
