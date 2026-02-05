import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/app_dimensions.dart';
import 'package:hajj_tracking_app/config/app_routes.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/group_data.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../config/gen/assets.gen.dart';
import '../auth/domain/models/user.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SharedPreferences prefs = Get.find();

  @override
  Widget build(BuildContext context) {
    var isUserLoggedIn = prefs.getBool(isUserLoggedInPref) ?? false;
    var isFirstOpen = prefs.getBool(isFirstOpenPref) ?? true;
    Timer(const Duration(seconds: 1), () {
      if (isUserLoggedIn) {
        Get.offAllNamed(routeMapScreen);
      }
      else {
        if(isFirstOpen){
          Get.offAllNamed(routeOnBoardingScreen);
        }
        else {
          Get.offAllNamed(routeLoginScreen);
        }
      }
    });

    return Container(
        color: colorPrimary,
        child: SafeArea(
          child: Column(
            children: [
              Container(
                  margin: EdgeInsets.all(25),
                  width: AppDimensions.getWidth(context, 80),
                  child: Image.asset(
                    ProjectAssets.icons.logo.path,
                    fit: BoxFit.fill,
                  )
              ),
              Image.asset(
                ProjectAssets.icons.logoLabel.path,
                fit: BoxFit.fill,
              ),
            ],
          ),
        ));
  }
}
