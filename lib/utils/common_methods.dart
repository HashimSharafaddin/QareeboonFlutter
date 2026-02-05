import 'dart:io';

import 'package:another_flushbar/flushbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/strings.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import 'package:intl/intl.dart' as intl;

import '../config/colors.dart';
import '../core/representation/enable_location_dialog.dart';
import '../features/groups/domain/models/hajj_steps_model.dart';


class CommonMethods {

  static void hideSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
  }

  static void showMySnackBar(BuildContext context, Text text) {

    // if(Platform.isAndroid){
    //   showCustomSnackBar(context, text);
    // }

    // else if(Platform.isIOS){
      showCustomFluchbar(context, text.data!);
    // }

  }


  static void showCustomSnackBar(BuildContext context, Text text) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.fixed,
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

    if( message.isNotEmpty){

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



  // Get the current location of the user (geolocator 13+: use locationSettings)
  return Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
  );

}



String getCurrentGroupStepName(int step, String groupType){
  String stpName = '';

  if(groupType=='1') {
    switch (step) {
      case 1: stpName = tr(Strings.step_ihram);
      case 2: stpName = tr(Strings.step_to_makkah);
      case 3: stpName = tr(Strings.step_tawaf_house);
      case 4: stpName = tr(Strings.step_saaee);
      case 5: stpName = tr(Strings.step_stay_mina);
      case 6: stpName = tr(Strings.step_arafa);
      case 7: stpName = tr(Strings.step_muzdalifa);
      case 8: stpName = tr(Strings.step_ramy_agaba);
      case 9: stpName = tr(Strings.step_hady_tahallul);
      case 10: stpName = tr(Strings.step_tawaf_ifada);
      case 11: stpName = tr(Strings.step_ramy_jamarat);
      case 12: stpName = tr(Strings.step_tawaf_widaa);
    }
  }
  else if(groupType=='2'){
    switch (step) {
      case 1: stpName = tr(Strings.step_ihram);
      case 2: stpName = tr(Strings.step_to_makkah);
      case 3: stpName = tr(Strings.step_tawaf_house);
      case 4: stpName = tr(Strings.step_saaee);
      case 5: stpName = '';
    }
  }

  return stpName;
}



List<HajjStepsModel> getStepsList(){

  var list = [
    HajjStepsModel(type: '1', name: Strings.step_ihram, order: '1', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_to_makkah, order: '2', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_tawaf_house, order: '3', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_saaee, order: '4', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_stay_mina, order: '5', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_arafa, order: '6', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_muzdalifa, order: '7', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_ramy_agaba, order: '8', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_hady_tahallul, order: '9', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_tawaf_ifada, order: '10', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_ramy_jamarat, order: '11', isLastFlag: '0'),
    HajjStepsModel(type: '1', name: Strings.step_tawaf_widaa, order: '12', isLastFlag: '1'),

    HajjStepsModel(type: '2', name: Strings.step_ihram, order: '1', isLastFlag: '0'),
    HajjStepsModel(type: '2', name: Strings.step_to_makkah, order: '2', isLastFlag: '0'),
    HajjStepsModel(type: '2', name: Strings.step_tawaf_house, order: '3', isLastFlag: '0'),
    HajjStepsModel(type: '2', name: Strings.step_saaee, order: '4', isLastFlag: '1'),
  ];
  return list;
}