import 'package:coin_calc/routes/app_pages.dart';
import 'package:coin_calc/services/app_lifecycle_service.dart';
import 'package:coin_calc/services/firebase_init_service.dart';
import 'package:coin_calc/services/remote_config_service.dart';
import 'package:coin_calc/utils/app_texts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ads/app_open_ad_manager.dart';
import 'ads/interstitial_ad_manager.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  // try {
  //   // Firebase init
  //   await Firebase.initializeApp(
  //     options: DefaultFirebaseOptions.currentPlatform,
  //   );
  //
  //   print('✅ Firebase initialized successfully');
  //
  //   // Remote config
  //   await RemoteConfigService.instance.initialize();
  //
  //   print('✅ Remote Config initialized');
  //
  // } catch (e) {
  //   print('❌ Firebase initialization error: $e');
  // }

  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  print('✅ Firebase initialized');
  await RemoteConfigService.instance.initialize();
  print('✅ Remote Config initialized');
  await MobileAds.instance.initialize();
  print('✅ Google Mobile Ads initialized');
  Get.put(AppLifecycleService());
  print('✅ App Lifecycle Service initialized');
  AppOpenAdManager.instance.loadAd();
  // Preload interstitial so the frequency threshold (e.g. 5) hi tap par ad ready mile
  InterstitialAdManager.instance.loadAd();

  // Start app immediately
  runApp(const MyApp());

  // Run non-critical services AFTER UI starts
  Future.microtask(() async {
    try {
      await FirebaseInitService.initializeAdSenseConfig();

      await FirebaseInitService.testAdSenseConfig();

      print('✅ AdSense initialized');
    } catch (e) {
      print('❌ AdSense initialization error: $e');
    }
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {

        // Show actual Flutter errors instead of black screen
        ErrorWidget.builder = (FlutterErrorDetails details) {
          return Material(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  details.exception.toString(),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        };

        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: AppTexts.appName,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
            ),
            useMaterial3: true,
          ),
          initialRoute: AppPages.INITIAL,
          getPages: AppPages.routes,
        );
      },
    );
  }
}