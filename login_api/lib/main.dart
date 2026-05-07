import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_practice/firebase_optons.dart';
import 'package:flutter_practice/src/core/services/registry_service/di.dart';
import 'package:flutter_practice/src/core/services/routing_service/named_routes.dart';
import 'package:flutter_practice/src/core/theme/app_theme.dart';
import 'package:flutter_practice/src/core/utils/app_size.dart';
import 'package:flutter_practice/src/core/utils/app_strings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_practice/src/core/services/network_service/handshake_resolver.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  await dotenv.load(fileName: ".env").then((value) async {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarDividerColor: Colors.white,
      ),
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]).then((value) async {
      setupLocator();
      //  await Hive.initFlutter();
      //  Hive.registerAdapter(
      //   HiveDbMapperAdapter(),
      // );
      // await NotificationService().initialize();
      // Test notification
      //await Future.delayed(const Duration(seconds: 5));
      // await NotificationService.showTestNotification();
      // await Firebase.initializeApp(
      //   options: DefaultFirebaseOptions.currentPlatform,
      // );
      runApp(const ProviderScope(child: MyApp()));
    });
  });
}

class MyApp extends StatelessWidget with AppSize, AppTheme {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: MediaQuery.sizeOf(context).width < 600.0
          ? const Size(390, 864)
          : Size(
              MediaQuery.of(context).size.width,
              MediaQuery.of(context).size.height,
            ),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: AppRouterGo.appRouter,
          title: AppStrings.hrmsMobile,
          //themeMode: ThemeMode.system,
          theme: lightTheme,
          //darkTheme: darkTheme,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.noScaling),
              child: child!,
            );
          },
        );
      },
    );
  }
}
