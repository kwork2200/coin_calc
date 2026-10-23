import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../ads/interstitial_ad_manager.dart';
import '../../models/guide_item_model.dart';
import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';

class BeginnerGuideController extends GetxController {
  final List<GuideItemModel> guideItems = const [
    GuideItemModel(
      title: 'How to Score Goals Easily',
      content: 'Focus on timing and positioning to score more goals.',
      steps: [
        'Use through passes',
        'Get close to goal',
        'Shoot at the right time',
      ],
      proTip: 'Shoot inside the penalty box',
    ),
    GuideItemModel(
      title: 'Basic Passing Tips',
      content: 'Quick passes help you keep control and create chances.',
      steps: [
        'Prefer short passes',
        'Pass and move',
        'Use one-touch passes when possible',
      ],
      proTip: 'Pass to open space, not to the defender',
    ),
    GuideItemModel(
      title: 'How to Defend Properly',
      content: 'Stay compact and force opponents wide.',
      steps: [
        'Hold your line',
        'Use match-up to block lanes',
        'Press only at the right moment',
      ],
      proTip: 'Don’t pull center-backs out of position',
    ),
    GuideItemModel(
      title: 'Goalkeeper Basics',
      content: 'Use positioning and manual control when needed.',
      steps: [
        'Avoid rushing too early',
        'Use keeper movement in 1v1',
        'Clear the ball safely',
      ],
      proTip: 'Cover the near post in tight angles',
    ),
    GuideItemModel(
      title: 'Simple Shooting Tips',
      content: 'Pick the right shot type based on the angle and distance.',
      steps: [
        'Use normal shot for close range',
        'Use finesse shot for far post',
        'Avoid shooting under pressure',
      ],
      proTip: 'Shoot after one extra touch to stabilize',
    ),
    GuideItemModel(
      title: 'Understanding Controls',
      content: 'Master the basics before learning advanced skills.',
      steps: [
        'Practice passing and shooting',
        'Learn sprint and dribble control',
        'Use match-up and tackle correctly',
      ],
      proTip: 'Customize controls if you mis-tap often',
    ),
  ];

  final List<GuideItemModel> advancedGuideItems = const [
    GuideItemModel(
      title: 'Advanced Dribbling Techniques',
      content: 'Use dribbling to beat defenders.',
      steps: ['Change direction', 'Use skill moves', 'Control speed'],
      proTip: 'Practice regularly',
    ),
    GuideItemModel(
      title: 'Best Counter Attack Strategy',
      content: 'Win the ball and attack quickly with few passes.',
      steps: [
        'Defend compact',
        'Use quick forward passes',
        'Finish fast before defense sets',
      ],
      proTip: 'Use fast wingers to stretch the backline',
    ),
    GuideItemModel(
      title: 'Perfect Shooting Techniques',
      content: 'Choose the right shot for angle and distance.',
      steps: [
        'Aim far post for open angles',
        'Use finesse for curl shots',
        'Shoot after a stable touch',
      ],
      proTip: 'Don’t spam shots from too far',
    ),
    GuideItemModel(
      title: 'Skill Moves Mastery',
      content: 'Use skills only when you have space and timing.',
      steps: [
        'Learn 2-3 core skills',
        'Use skills in 1v1',
        'Exit with a burst of speed',
      ],
      proTip: 'Cancel the skill if defender reads it',
    ),
    GuideItemModel(
      title: 'High Press Strategy',
      content: 'Press smartly to force mistakes without breaking shape.',
      steps: [
        'Press with midfielders first',
        'Cover passing lanes',
        'Switch players quickly',
      ],
      proTip: 'Stop pressing if you miss the tackle',
    ),
    GuideItemModel(
      title: 'Long Pass Strategy',
      content: 'Switch play to exploit open space behind full-backs.',
      steps: [
        'Scan for free winger',
        'Use lofted pass in space',
        'Control and attack quickly',
      ],
      proTip: 'Use long passes after pulling defense to one side',
    ),
  ];

  final List<GuideItemModel> tutorialGuideItems = const [
    GuideItemModel(
      title: 'How to Play Online Matches',
      content: 'Play against real players online.',
      steps: ['Use stable internet', 'Select mode', 'Start match'],
      proTip: 'Avoid lag',
    ),
    GuideItemModel(
      title: 'How to Rank Up Fast',
      content: 'Focus on consistent wins and smart squad building.',
      steps: [
        'Play daily events',
        'Upgrade key players first',
        'Avoid risky formations early',
      ],
      proTip: 'Stick to one playstyle until you master it',
    ),
    GuideItemModel(
      title: 'How to Build Strong Team',
      content: 'Balance your squad with roles and chemistry.',
      steps: [
        'Choose a main formation',
        'Pick players for positions',
        'Upgrade weakest spots first',
      ],
      proTip: 'Don’t spend all coins on one player',
    ),
    GuideItemModel(
      title: 'How to Use Events',
      content: 'Events give rewards and help you improve quickly.',
      steps: [
        'Check event requirements',
        'Use event-boost players',
        'Finish all matches for rewards',
      ],
      proTip: 'Play events first before friendly matches',
    ),
    GuideItemModel(
      title: 'How to Upgrade Players',
      content: 'Upgrade only the players you use most.',
      steps: [
        'Train main squad',
        'Upgrade skills for your role',
        'Test in matches and adjust',
      ],
      proTip: 'Don’t waste items on bench players',
    ),
    GuideItemModel(
      title: 'How to Manage Team',
      content: 'Keep your team balanced and ready for different opponents.',
      steps: [
        'Create 2 formations',
        'Set substitutes for fatigue',
        'Adjust tactics based on opponent',
      ],
      proTip: 'Save one defensive and one attacking setup',
    ),
  ];
  Future<void> onBeginnerGuideItemTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(AppRoutes.beginnerGuideTipsList);
  }

  Future<void> onAdvancedGuideTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(AppRoutes.advancedGuideTipsList);
  }

  Future<void> onTutorialGuideTap() async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(AppRoutes.tutorialGuideTipsList);
  }

  Future<void> onGuideItemTap(GuideItemModel item, String promoText) async {
    await InterstitialAdManager.instance.showAdIfAvailable();
    openRemoteUrl();
    Get.toNamed(
      AppRoutes.guideDetail,
      arguments: {'item': item, 'promoText': promoText},
    );
  }

  void onQuizAdTap() {
    openRemoteUrl();
  }

  Future<void> openRemoteUrl() async {
    final url = RemoteConfigService.instance.appUrl;

    //   final uri = Uri.parse(url);
    //
    //   if (await canLaunchUrl(uri)) {
    //     await launchUrl(uri, mode: LaunchMode.externalApplication);
    //   }
  }
}
