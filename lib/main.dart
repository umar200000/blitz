import 'dart:ui';

import 'package:blitz/router/app_routers.dart';
import 'package:blitz/service/device_info/device_info_service.dart';
import 'package:blitz/static_variable/static_variable.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'config/theme/colors/theme_colors.dart';
import 'config/theme/theme_notifer/theme_notifer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  // SystemChrome.setSystemUIOverlayStyle(
  //   SystemUiOverlayStyle(
  //     statusBarColor: Colors.transparent,
  //     statusBarIconBrightness: Brightness.dark, // Qora iconlar
  //     statusBarBrightness: Brightness.light, // iOS uchun
  //   ),
  // );

  await EasyLocalization.ensureInitialized();
  final deviceInfo = await DeviceInfoService().getDeviceData();
  print("Device InFo: $deviceInfo");

  runApp(
    EasyLocalization(
      path: "assets/easy_localization/json_language",
      supportedLocales: const [Locale("uz"), Locale("en"), Locale("de")],
      useOnlyLangCode: true,
      fallbackLocale: const Locale("de"),
      child: BliztApp(),
    ),
  );
}

class BliztApp extends StatefulWidget {
  const BliztApp({super.key});

  @override
  State<BliztApp> createState() => _BliztAppState();
}

class _BliztAppState extends State<BliztApp> with WidgetsBindingObserver {
  // WidgetsBinding va PlatformDispatcher sistemada dark/light fonlarini o'zgarishidan habar beradi

  late final WidgetsBinding _widgetsBinding;
  late final PlatformDispatcher _window;
  @override
  void initState() {
    // ularga qimat init ni ichida beramiz
    _widgetsBinding = WidgetsBinding.instance;
    _widgetsBinding.addObserver(this);
    _window = _widgetsBinding.platformDispatcher;
    super.initState();
  }

  // bu funksa sistemada nimadi o'zgarsa ishlidi
  @override
  void didChangePlatformBrightness() {
    // sistemada dark va light mode o'zgarsa telefondayam o'zgarishini tamilidi
    ThemeNotifier.changeBrightness(_window.platformBrightness);
    super.didChangePlatformBrightness();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: ValueListenableBuilder(
        valueListenable: ThemeNotifier.appBrightness,
        builder: (context, value, child) {
          return MaterialApp(
            navigatorKey: navigatorKey,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.getTheme(brightness: value).themeData,
            builder: (context, child) {
              // child = EasyLoading.init()(context, child);
              return MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.linear(1.0)),
                child: child!,
              );
            },
            onGenerateRoute: (settings) {
              return CupertinoPageRoute(
                builder: (context) {
                  return appRoutes(settings);
                },
                settings: settings,
              );
            },
          );
        },
      ),
    );
  }
}
