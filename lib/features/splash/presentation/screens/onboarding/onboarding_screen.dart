
import 'dart:async';
import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hajj_tracking_app/config/app_dimensions.dart';
import 'package:hajj_tracking_app/config/strings.dart';
import 'package:hajj_tracking_app/features/splash/presentation/screens/onboarding/onboarding_widget_one.dart';
import 'package:hajj_tracking_app/features/splash/presentation/screens/onboarding/onboarding_widget_three.dart';
import 'package:hajj_tracking_app/utils/common_methods.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../config/app_routes.dart';
import '../../../../../config/colors.dart';
import '../../../../../core/representation/app_texts.dart';
import 'onboarding_widget_two.dart';




class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({Key? key}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();

}

class _OnboardingScreenState extends State<OnboardingScreen> {


  int selectedIndex =0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
        Container (
          width: double.infinity,
            // alignment: Alignment.center,
            child: getCurrentOnBoardingWidget()
      ),
    );
  }





  Widget getCurrentOnBoardingWidget(){


    return


      Stack(
        
        children: [

          AnimatedOpacity(
              opacity: selectedIndex==2?1.0:00,
              duration: Duration(milliseconds: 500),
              child: OnBoardingWidgetThree(),
          ),




          AnimatedOpacity(
            opacity: selectedIndex==1?1.0:00,
            duration: Duration(milliseconds: 500),
            child:
            OnBoardingWidgetTwo(),

          ),



          AnimatedOpacity(
            opacity: selectedIndex==0?1.0:00,
            duration: Duration(milliseconds: 500),
            child: OnBoardingWidgetOne(),
          ),






          Positioned.directional(
              textDirection: TextDirection.rtl,
              bottom: AppDimensions.getHeight(context, 20),
              end: 0,
              child:

              InkWell(
                child: Container(
                  color: colorPrimary,
                  padding: EdgeInsets.all(15),
                  child: Icon(Icons.arrow_forward_ios_outlined, color: Colors.white,),
                ),

                onTap: () {

                  if(selectedIndex==2){
                    SharedPreferences prefs = Get.find();
                    prefs.setBool(isFirstOpenPref, true);

                    Get.offAndToNamed(routeLoginScreen);
                  }
                  else {
                    selectedIndex ++;
                    setState(() {});
                  }

                },
              )
          ),


          Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: _indicators())
      
        ],
      );
  }



  _indicators(){

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          buildIndicator(selectedIndex==0),
          buildIndicator(selectedIndex==1),
          buildIndicator(selectedIndex==2),
        ],

      ),
    );

  }




  Widget buildIndicator (bool isSelected){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: Container(
        height: isSelected ?15 :10,
        width: isSelected ?15 :10,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isSelected ? colorPrimary : textColor2,
        ),
      ),
    );
  }





}
