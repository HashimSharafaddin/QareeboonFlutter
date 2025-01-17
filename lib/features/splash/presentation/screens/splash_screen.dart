import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/app_routes.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/group_data.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../config/gen/assets.gen.dart';
import '../../../auth/domain/models/user.dart';

class SplashScreen extends StatelessWidget {

  SplashScreen({super.key});


  final SharedPreferences prefs = Get.find();
  var  isUserLoggedIn = false;

  @override
  Widget build(BuildContext context) {


    // var g = GroupDataModel(gId: '1',gCode: '1_20241118004643', gName: '', gDesc: '', currentStep: '1', groupType: '1');
    // saveGroup(g, false);
    // //
    // //
    // var modl = UserModel(uID: 2,mobile: '777666999',email: '777666999',gender: '1',lastName: 'ali',firstName: 'ahmed', age: '25');
    // saveUser(modl);

    isUserLoggedIn = prefs.getBool(isUserLoggedInPref) ?? false;
    Timer(const Duration(seconds: 1), () {
      if(isUserLoggedIn){
        Get.offAndToNamed(routeMapScreen);
      }
      else {
        Get.offAndToNamed(routeLoginScreen);
      }

      // Get.offAndToNamed(routeLoginScreen);

    });

    return Container(


        color: colorPrimary,
        child:

      SafeArea(
        child: Column(
          children: [
        
            Container(
                  margin: EdgeInsets.all(25),
                  child: Image.asset(
                    ProjectAssets.icons.logo.path,
                    fit: BoxFit.fill,
                    // width: 200,
                    // height: 140,
                  )
            ),
        
            Image.asset(
               ProjectAssets.icons.logoLabel.path,
               fit: BoxFit.fill,

             ),
        
        
        
          ],
        ),
      )


    );

  }




}