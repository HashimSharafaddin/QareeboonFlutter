import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/strings.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import 'package:intl/intl.dart' as intl;
import 'dart:io';
import 'package:flutter/material.dart';

import '../config/colors.dart';
import '../core/representation/enable_location_dialog.dart';
import '../features/groups/domain/models/hajj_steps_model.dart';




// AppLocalizations? getLocaleText(BuildContext context){
//   return AppLocalizations.of(context);
// }

Future<String> getLangId() async {
  bool isAr = await SharedPreferencesHelper.instance
      .getShardPreferencesBoolean(isArabic);
  return isAr ? '1' : "2";
}



class CommonMethods {
  static bool isDirectionRTL(BuildContext context) {
    return intl.Bidi.isRtlLanguage(Localizations.localeOf(context).languageCode);
  }

  static TextDirection getDirection(BuildContext context) {
    return intl.Bidi.isRtlLanguage(Localizations.localeOf(context).languageCode) == true ? TextDirection.rtl : TextDirection.ltr;
  }

    static Future<String> getLangId() async {
      bool isAr = await SharedPreferencesHelper.instance.getShardPreferencesBoolean(isArabic);
      return isAr ? '1' : "2";
    }


  static void hideSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
  }

  static void showMySnackBar(BuildContext context, Text text) {

    if(Platform.isAndroid){
      showCustomSnackBar(context, text);
    }

    else if(Platform.isIOS){
      showCustomFluchbar(context, text.data!);
    }

  }


  static void showCustomSnackBar(BuildContext context, Text text) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
        duration: const Duration(seconds: 3),
        dismissDirection: DismissDirection.horizontal,
        showCloseIcon: true,
        closeIconColor: Colors.yellowAccent,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        content: text,
      ),
    );
  }


  static showCustomFluchbar(BuildContext context, String message) {
    Flushbar(
      message: message,
      icon: const Icon(Icons.error, size: 28.0, color: Colors.redAccent),
      margin: const EdgeInsets.all(6.0),
      flushbarStyle: FlushbarStyle.FLOATING,
      flushbarPosition: FlushbarPosition.TOP,
      textDirection: Directionality.of(context),
      borderRadius: BorderRadius.circular(12),
      duration: const Duration(seconds: 3),
      leftBarIndicatorColor: colorPrimary,
    ).show(context);
  }

}


Future<Position?> getCurrentLocationPosition(BuildContext context) async {

  bool serviceEnabled;
  LocationPermission permission = await Geolocator.checkPermission();
  serviceEnabled = await Geolocator.isLocationServiceEnabled();

  if (!serviceEnabled) {
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return EnableLocationDialog(type: enableGps);
      },
    );
    return null;
  } // Request permission to get the user's location

  // permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {


    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const EnableLocationDialog(type: enableLocationPermission);
      },
    );
    return null;
  }

  if (permission != LocationPermission.whileInUse &&
      permission != LocationPermission.always) {
    return null;
  }



  // Get the current location of the user
  return Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

}



String getCurrentGroupStepName(int step, String groupType){
  String stpName = '';

  if(groupType=='1') {
    switch (step) {
      case 1:stpName = 'الإحرام';
      case 2:stpName = 'التوجه إلى مكه';
      case 3:stpName = 'الطواف بالبيت الحرام';
      case 4:stpName = 'السعي بين الصفا والمروة';
      case 5:stpName = 'المبيت بمنى';
      case 6:stpName = 'الوقوف بعرفة';
      case 7:stpName = 'المبيت بمزدلفة';
      case 8:stpName = 'رمي جمرة العقبة';
      case 9:stpName = 'الهدي والتحلل';
      case 10: stpName = 'طواف الإفاضة';
      case 11: stpName = 'رمي الجمرات';
      case 12: stpName = 'طواف الوداع';
    }
  }
  else if(groupType=='2'){
    switch (step) {
      case 1: stpName = 'الإحرام';
      case 2: stpName = 'التوجه إلى مكه';
      case 3: stpName = 'الطواف بالبيت الحرام';
      case 4: stpName = 'السعي بين الصفا والمروة';
      case 5: stpName = '';
    }
  }


  return stpName;
}



List<HajjStepsModel> getStepsList(){

  var list = [
    HajjStepsModel(type: '1', name: 'الإحرام', order: '1', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: 'التوجه إلى مكه', order: '2' , isLastFlag: '0' ),
    HajjStepsModel(type: '1', name: 'الطواف بالبيت الحرام', order: '3', isLastFlag:'0' ),
    HajjStepsModel(type: '1', name: 'السعي بين الصفا والمروة', order: '4', isLastFlag:'0' ),
    HajjStepsModel(type: '1', name: 'المبيت بمنى', order: '5' , isLastFlag: '0'),
    HajjStepsModel(type: '1', name: 'الوقوف بعرفة', order: '6', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: 'المبيت بمزدلفة', order: '7', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: 'رمي جمرة العقبة', order: '8', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: 'الهدي والتحلل', order: '9', isLastFlag:'0' ),
    HajjStepsModel(type: '1', name:  'طواف الإفاضة', order: '10', isLastFlag: '0'),
    HajjStepsModel(type: '1', name:  'رمي الجمرات', order: '11', isLastFlag: '0'),
    HajjStepsModel(type: '1', name:  'طواف الوداع', order: '12', isLastFlag: '1'),

    HajjStepsModel(type: '2', name: 'الإحرام', order: '1', isLastFlag: '0'),
    HajjStepsModel(type: '2', name: 'التوجه إلى مكه', order: '2', isLastFlag: '0'),
    HajjStepsModel(type: '2', name: 'الطواف بالبيت الحرام' , order: '3', isLastFlag: '0' ),
    HajjStepsModel(type: '2', name: 'السعي بين الصفا والمروة' , order: '4', isLastFlag: '1' )
  ];
  return list;
}