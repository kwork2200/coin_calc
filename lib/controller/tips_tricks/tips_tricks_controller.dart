import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../ads/interstitial_ad_manager.dart';
import '../../models/tips_tricks_item_model.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';
import '../../utils/app_texts.dart';

class TipsTricksController extends GetxController {
  final List<TipsTricksItemModel> beginnerTips = const [
    TipsTricksItemModel(
      title: 'Choose Balanced Formation',
      description:
          'A balanced formation is the foundation of a strong team setup. It keeps stability in attack and defense, reduces gaps, and improves passing options. Beginners often choose very attacking formations and get countered easily. Start with a balanced setup, learn movement, and then try advanced formations.',
      howToUse: [
        'Start with a 4-3-3 or 4-2-3-1',
        'Keep at least 2 midfielders for support',
        'Avoid using too many attackers at once',
      ],
    ),
    TipsTricksItemModel(
      title: 'Use Short Passing',
      description:
          'Short passes help you keep control and build attacks safely. They reduce turnovers and help you move the opponent out of position.',
      howToUse: [
        'Pass to the nearest open player',
        'Use one-touch passes when safe',
        'Move after passing to create triangles',
      ],
    ),
    TipsTricksItemModel(
      title: 'Learn Basic Controls',
      description:
          'Master basic controls first (pass, shoot, sprint, tackle). This improves decision making and reduces mistakes in matches.',
      howToUse: [
        'Practice in training mode',
        'Learn match-up and tackle timing',
        'Avoid pressing sprint all the time',
      ],
    ),
    TipsTricksItemModel(
      title: 'Use Camera Settings',
      description:
          'Good camera settings help you see more of the field, spot runs earlier, and defend better.',
      howToUse: [
        'Try a wider camera angle',
        'Increase zoom-out if available',
        'Use the same camera consistently to build muscle memory',
      ],
    ),
    TipsTricksItemModel(
      title: 'Use Training Mode',
      description:
          'Training mode is the fastest way to learn controls, shots, and defending without pressure.',
      howToUse: [
        'Practice passing and first touch',
        'Try different shot types',
        'Practice defending 1v1',
      ],
    ),
    TipsTricksItemModel(
      title: 'Watch Player Movement',
      description:
          'Watch player runs and spacing. Good movement creates easy passes and better scoring chances.',
      howToUse: [
        'Look at winger runs behind full-backs',
        'Use through pass when space opens',
        'Don’t force passes into crowded areas',
      ],
    ),
  ];

  final List<TipsTricksItemModel> attackingTips = const [
    TipsTricksItemModel(
      title: 'Use Through Pass Wisely',
      description:
          'Use through passes only when there is clear space behind the defense.',
      howToUse: [
        'Wait for the forward to start the run',
        'Aim into open space, not directly to feet',
        'Avoid spamming through pass every attack',
      ],
    ),
    TipsTricksItemModel(
      title: 'Finish Inside Box',
      description:
          'Shots inside the penalty box have a much higher chance to score.',
      howToUse: [
        'Take one extra touch to stabilize',
        'Aim far post for open angles',
        'Avoid shooting under heavy pressure',
      ],
    ),
    TipsTricksItemModel(
      title: 'Use Wide Play',
      description:
          'Using wings stretches defense and creates space in the middle.',
      howToUse: [
        'Switch play from left to right',
        'Cut back passes from the byline',
        'Cross only when you have support in box',
      ],
    ),
  ];

  final List<TipsTricksItemModel> defendingTips = const [
    TipsTricksItemModel(
      title: 'Stay Compact',
      description:
          'Keep your defense compact to block passing lanes and reduce gaps.',
      howToUse: [
        'Don’t pull center-backs out',
        'Use midfielders to press first',
        'Force opponents wide',
      ],
    ),
    TipsTricksItemModel(
      title: 'Use Match-up',
      description:
          'Match-up helps you block shots and passes without over-committing.',
      howToUse: [
        'Hold match-up to face attacker',
        'Delay and wait for mistake',
        'Tackle only when ball is exposed',
      ],
    ),
    TipsTricksItemModel(
      title: 'Switch Players Quickly',
      description: 'Quick switching helps you keep shape and stop runs early.',
      howToUse: [
        'Switch to closest defender',
        'Track through-ball runs',
        'Avoid chasing with one player too long',
      ],
    ),
  ];

  final List<TipsTricksItemModel> skillsDribbling = const [
    TipsTricksItemModel(
      title: 'Use Simple Dribble',
      description:
          'Simple dribbles are safer than flashy skills in tight spaces.',
      howToUse: [
        'Change direction to create angle',
        'Use small touches near defenders',
        'Accelerate after beating opponent',
      ],
    ),
    TipsTricksItemModel(
      title: 'Control Speed',
      description:
          'Speed control helps you keep the ball and avoid losing possession.',
      howToUse: [
        'Don’t sprint constantly',
        'Slow down near defenders',
        'Burst sprint only after space opens',
      ],
    ),
    TipsTricksItemModel(
      title: 'Use Skills With Timing',
      description: 'Skills work best when defender commits or gives space.',
      howToUse: [
        'Use 1-2 main skills repeatedly',
        'Do skills in 1v1 situations',
        'Exit skill with sprint into space',
      ],
    ),
  ];

  final List<TipsTricksItemModel> advancedTricks = const [
    TipsTricksItemModel(
      title: 'Manual Player Switching',
      description:
          'Manual switching gives better control in defense and transitions.',
      howToUse: [
        'Switch early to cover runs',
        'Use right stick if available',
        'Practice in training mode',
      ],
    ),
    TipsTricksItemModel(
      title: 'Use Quick Counter',
      description:
          'Quick counters are effective after winning the ball in midfield.',
      howToUse: [
        'Pass forward immediately',
        'Attack the open side',
        'Finish before defense resets',
      ],
    ),
    TipsTricksItemModel(
      title: 'Tactical Adjustments',
      description:
          'Change tactics based on opponent playstyle to win more games.',
      howToUse: [
        'Lower defensive line vs fast forwards',
        'Use wide attack vs narrow defense',
        'Keep one defensive formation ready',
      ],
    ),
  ];

  Future<void> onBeginnerTipsTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(
      AppRoutes.tipsTricksList,
      arguments: {
        'title': AppTexts.beginnerTips,
        'items': beginnerTips,
        'listPromoText': AppTexts.free1000Coins,
        'detailPromoText': AppTexts.free5000Coins,
      },
    );
  }

  Future<void> onAttackingTipsTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(
      AppRoutes.tipsTricksList,
      arguments: {
        'title': AppTexts.attackingTips,
        'items': attackingTips,
        'listPromoText': AppTexts.free1000Coins,
        'detailPromoText': AppTexts.free5000Coins,
      },
    );
  }

  Future<void> onDefendingTipsTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(
      AppRoutes.tipsTricksList,
      arguments: {
        'title': AppTexts.defendingTips,
        'items': defendingTips,
        'listPromoText': AppTexts.free1000Coins,
        'detailPromoText': AppTexts.free5000Coins,
      },
    );
  }

  Future<void> onSkillsDribblingTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(
      AppRoutes.tipsTricksList,
      arguments: {
        'title': AppTexts.skillsDribbling,
        'items': skillsDribbling,
        'listPromoText': AppTexts.free1000Coins,
        'detailPromoText': AppTexts.free5000Coins,
      },
    );
  }

  Future<void> onAdvancedTricksTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(
      AppRoutes.tipsTricksList,
      arguments: {
        'title': AppTexts.advancedTricks,
        'items': advancedTricks,
        'listPromoText': AppTexts.free1000Coins,
        'detailPromoText': AppTexts.free5000Coins,
      },
    );
  }

  Future<void> onTipTap(
    TipsTricksItemModel item,
    String categoryTitle,
    String promoText,
  ) async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(
      AppRoutes.tipsTricksDetail,
      arguments: {'title': categoryTitle, 'item': item, 'promoText': promoText},
    );
  }

  void onQuizAdTap() {
    openRemoteUrl();
    Get.toNamed(AppRoutes.quiz);
  }

  Future<void> openRemoteUrl() async {
    final url = RemoteConfigService.instance.appUrl;

    final uri = Uri.parse(url);

    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
  }
}
