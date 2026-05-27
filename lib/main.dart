import 'package:coin_calc/routes/app_pages.dart';
import 'package:coin_calc/services/firebase_init_service.dart';
import 'package:coin_calc/services/remote_config_service.dart';
import 'package:coin_calc/utils/app_texts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize local storage first
  await GetStorage.init();

  try {
    // Firebase init
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    print('✅ Firebase initialized successfully');

    // Remote config
    await RemoteConfigService().initialize();

    print('✅ Remote Config initialized');

  } catch (e) {
    print('❌ Firebase initialization error: $e');
  }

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