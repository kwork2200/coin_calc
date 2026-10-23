import 'package:coin_calc/routes/game_play_quiz_binding.dart';
import 'package:coin_calc/routes/home_binding.dart';
import 'package:coin_calc/routes/coins_quiz_binding.dart';
import 'package:coin_calc/routes/player_quiz_binding.dart';
import 'package:coin_calc/routes/players_binding.dart';
import 'package:coin_calc/routes/player_information_binding.dart';
import 'package:coin_calc/routes/quiz_binding.dart';
import 'package:coin_calc/routes/saved_team_detail_binding.dart';
import 'package:coin_calc/routes/saved_teams_binding.dart';
import 'package:coin_calc/routes/squad_builder_binding.dart';
import 'package:coin_calc/routes/select_player_binding.dart';
import 'package:coin_calc/routes/settings_binding.dart';
import 'package:coin_calc/routes/spin_wheel_binding.dart';
import 'package:coin_calc/routes/teams_binding.dart';
import 'package:coin_calc/routes/tips_tricks_binding.dart';
import 'package:coin_calc/routes/win_scratch_binding.dart';
import 'package:coin_calc/screens/quiz/gameplay_quiz_screen.dart';
import 'package:coin_calc/screens/quiz/player_quiz_screen.dart';
import 'package:coin_calc/screens/settings/about_us_screen.dart';
import 'package:coin_calc/screens/settings/contact_us_screen.dart';
import 'package:coin_calc/screens/settings/privacy_policy_screen.dart';
import 'package:coin_calc/screens/settings/settings_screen.dart';
import 'package:coin_calc/screens/settings/terms_conditions_screen.dart';
import 'package:get/get.dart';

import '../controller/onboarding/onboarding_controller.dart';
import '../controller/splash/splash_controller.dart';
import '../screens/beginner_guide/beginner_guide_screen.dart';
import '../screens/beginner_guide/beginner_guide_tips_list_screen.dart';
import '../screens/beginner_guide/advanced_guide_tips_list_screen.dart';
import '../screens/beginner_guide/guide_detail_screen.dart';
import '../screens/beginner_guide/tutorial_guide_tips_list_screen.dart';
import '../screens/calculator/calculator_screen.dart';
import '../screens/calculator/coin_calculator_screen.dart';
import '../screens/calculator/convert_coins_screen.dart';
import '../screens/calculator/gp_calculator_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/players/players_screen.dart';
import '../screens/players/player_information_screen.dart';
import '../screens/quiz/quiz_screen.dart';
import '../screens/quiz/coins_quiz_screen.dart';
import '../screens/spin_wheel/spin_wheel_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/teams/teams_screen.dart';
import '../screens/teams/squad_builder_screen.dart';
import '../screens/teams/select_player_screen.dart';
import '../screens/teams/saved_teams_screen.dart';
import '../screens/teams/saved_team_detail_screen.dart';
import '../screens/tips_tricks/tips_tricks_screen.dart';
import '../screens/tips_tricks/tips_tricks_detail_screen.dart';
import '../screens/tips_tricks/tips_tricks_list_screen.dart';
import '../screens/win_scratch/win_scratch_screen.dart';
import 'BeginnerGuideTipsList_binding.dart';
import 'app_routes.dart';
import 'beginner_guide_binding.dart';
import 'calculator_binding.dart';

class AppPages {
  AppPages._();

  // static const INITIAL = AppRoutes.home;
  static const INITIAL = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: BindingsBuilder(() {
        Get.put(SplashController());
      }),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: BindingsBuilder(() {
        Get.put(OnboardingController());
      }),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.calculator,
      page: () => const CalculatorScreen(),
      binding: CalculatorBinding(),
    ),
    GetPage(
      name: AppRoutes.gpCalculator,
      page: () => const GpCalculatorScreen(),
      binding: CalculatorBinding(),
    ),
    GetPage(
      name: AppRoutes.coinCalculator,
      page: () => const CoinCalculatorScreen(),
      binding: CalculatorBinding(),
    ),
    GetPage(
      name: AppRoutes.convertCoins,
      page: () => const ConvertCoinsScreen(),
      binding: CalculatorBinding(),
    ),
    GetPage(
      name: AppRoutes.tipsTricks,
      page: () => const TipsTricksScreen(),
      binding: TipsTricksBinding(),
    ),
    GetPage(
      name: AppRoutes.tipsTricksList,
      page: () => const TipsTricksListScreen(),
      binding: TipsTricksBinding(),
    ),
    GetPage(
      name: AppRoutes.tipsTricksDetail,
      page: () => const TipsTricksDetailScreen(),
    ),
    GetPage(
      name: AppRoutes.beginnerGuide,
      page: () => const BeginnerGuideScreen(),
      binding: BeginnerGuideBinding(),
    ),
    GetPage(
      name: AppRoutes.guideDetail,
      page: () => const GuideDetailScreen(),
    ),
    GetPage(
      name: AppRoutes.players,
      page: () => const PlayersScreen(),
      binding: PlayersBinding(),
    ),
    GetPage(
      name: AppRoutes.playerInformation,
      page: () => const PlayerInformationScreen(),
      binding: PlayerInformationBinding(),
    ),
    GetPage(
      name: AppRoutes.winScratch,
      page: () => const WinScratchScreen(),
      binding: WinScratchBinding(),
    ),
    GetPage(
      name: AppRoutes.spinWheel,
      page: () => const SpinWheelScreen(),
      binding: SpinWheelBinding(),
    ),
    GetPage(
      name: AppRoutes.quiz,
      page: () => const QuizScreen(),
      binding: QuizBinding(),
    ),
    GetPage(
      name: AppRoutes.coinsQuiz,
      page: () => const CoinsQuizScreen(),
      binding: CoinsQuizBinding(),
    ),
    GetPage(
      name: AppRoutes.gamePlayQuiz,
      page: () => const GameplayQuizScreen(),
      binding: GamePlayQuizBindingBinding(),
    ),
    GetPage(
      name: AppRoutes.playerQuiz,
      page: () => PlayerQuizScreen(),
      binding: PlayerQuizBindingBinding(),
    ),
    GetPage(
      name: AppRoutes.teams,
      page: () => const TeamsScreen(),
      binding: TeamsBinding(),
    ),
    GetPage(
      name: AppRoutes.squadBuilder,
      page: () => const SquadBuilderScreen(),
      binding: SquadBuilderBinding(),
    ),
    GetPage(
      name: AppRoutes.selectPlayer,
      page: () => const SelectPlayerScreen(),
      binding: SelectPlayerBinding(),
    ),
    GetPage(
      name: AppRoutes.savedTeams,
      page: () => const SavedTeamsScreen(),
      binding: SavedTeamsBinding(),
    ),
    GetPage(
      name: AppRoutes.savedTeamDetail,
      page: () => const SavedTeamDetailScreen(),
      binding: SavedTeamDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.setting,
      page: () => const SettingsScreen(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.privacyPolicy,
      page: () => const PrivacyPolicyScreen(),
    ),
    GetPage(
      name: AppRoutes.aboutUs,
      page: () => const AboutUsScreen(),
    ),
    GetPage(
      name: AppRoutes.contactUs,
      page: () => const ContactUsScreen(),
    ),
    GetPage(
      name: AppRoutes.termsConditions,
      page: () => const TermsConditionsScreen(),
    ),
    GetPage(
      name: AppRoutes.beginnerGuideTipsList,
      page: () => const BeginnerGuideTipsListScreen(),
      binding: BeginnerGuideTipsList(),
    ),
    GetPage(
      name: AppRoutes.advancedGuideTipsList,
      page: () => const AdvancedGuideTipsListScreen(),
      binding: BeginnerGuideTipsList(),
    ),
    GetPage(
      name: AppRoutes.tutorialGuideTipsList,
      page: () => const TutorialGuideTipsListScreen(),
      binding: BeginnerGuideTipsList(),
    ),
  ];
}
