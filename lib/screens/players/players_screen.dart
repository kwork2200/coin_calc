import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


import '../../ads/ad_on_back_wrapper.dart';
import '../../ads/hybrid_banner_ad_widget.dart';
import '../../ads/hybrid_native_ad_widget.dart';
import '../../controller/players/players_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_texts.dart';
import '../../widgets/components/dark_screen_header.dart';
import '../../widgets/components/player_card.dart';
import '../../widgets/components/spacing_widget.dart';

class PlayersScreen extends GetView<PlayersController> {
  const PlayersScreen({super.key});

  /// Grid ke columns — 2 item = ek row.
  static const int _columns = 2;

  /// Row aur column ke beech ka gap.
  static const double _gridGap = 12;

  /// Kitne item ke baad native ad aayega (2 = har row ke baad).
  static const int _adEveryItems = 2;

  /// Player grid banata hai — har 2 item (ek row) ke niche hybrid native ad.
  List<Widget> _buildPlayerGrid() {
    final players = controller.players;
    final widgets = <Widget>[];

    for (var start = 0; start < players.length; start += _columns) {
      final rowPlayers = players.skip(start).take(_columns).toList();
      final isLastRow = start + _columns >= players.length;

      widgets.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < _columns; i++) ...[
              if (i > 0) SizedBox(width: _gridGap.w),
              Expanded(
                child: i < rowPlayers.length
                    ? AspectRatio(
                        aspectRatio: 0.75,
                        child: PlayerCard(
                          player: rowPlayers[i],
                          onTap: () => controller.onPlayerTap(rowPlayers[i]),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ],
        ),
      );

      if (isLastRow) break;

      widgets.add(Spacing.height(_gridGap));

      // ── Hybrid native ad after every 2 items ───────────────────────────
      if ((start + _columns) % _adEveryItems == 0) {
        widgets.add(
          const HybridNativeAdWidget(
            adKey: 'players',
            smallHeight: 70,
            height: 130,
          ),
        );
        widgets.add(Spacing.height(_gridGap));
      }
    }

    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    return AdOnBackWrapper(
      child: Scaffold(
        backgroundColor: AppColors.scaffoldDark,
        // ── Bottom Hybrid Banner Ad (fixed) ────────────────────────────────
        bottomNavigationBar: const SafeArea(
          top: false,
          child: HybridBannerAdWidget(),
        ),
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
                  title: AppTexts.players,
                  isHeaderBar: true,
                  onBack: () => handleBackWithAd(context),
                ),
                Spacing.height(AppDimensions.marginMedium),
                ..._buildPlayerGrid(),
                Spacing.height(AppDimensions.marginMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
