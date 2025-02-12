import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/utils/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'binding.dart' as di;

import 'config/app_routes.dart';
import 'config/theme.dart';
import 'features/splash/presentation/screens/splash/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeFlutterLocalNotificationsPlugin();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light));
  // Force Portrait
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  await di.init();
  setLocaleIdentifier('ar'); // for GeoCoding

  runApp(MyApp());
}


class MyApp extends StatefulWidget {

  const MyApp({Key? key}) : super(key: key);


  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      locale:  const Locale('ar', 'EG'),
      // supportedLocales: context.supportedLocales,
      initialRoute: '/',
      unknownRoute: GetPage(name: '/notfound', page: () =>   SplashScreen()),
      getPages: appPages,
      theme: AppTheme.themeData(context),
      home:  SplashScreen(),
      // home:  SplashScreen(),
    );
  }
}

