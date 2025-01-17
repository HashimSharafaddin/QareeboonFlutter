import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
 import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hajj_tracking_app/features/map/domain/request/add_gather_point_request.dart';
import 'package:hajj_tracking_app/features/map/domain/models/current_location.dart';
import 'package:hajj_tracking_app/features/map/domain/repo/map_repository.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../config/app_routes.dart';
import '../../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../../core/domain/utils/request_obj.dart';
import '../../../../../utils/common_methods.dart';


class GatheringPointsController extends GetxController {

  MapRepository mapRepository;

  GatheringPointsController({required this.mapRepository});




  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();



  }


  var userInGroup = false.obs;
  var userIsGroupCreator = false.obs;

  final List<Marker> markers = <Marker>[];


  var pinPillPosition = 0.obs;
  var selectedMember = Rxn<CurrentLocationModel>();


///////////////////////////////////////////////////////////////////





  var isLoading = false.obs;
  var isSuccess = false.obs;






  Future<void> startAddNewPoint(String name, String desc,  String time, LatLng? latLng) async {

    if(latLng!=null){
      addNewPont(name, desc, time,  '${latLng.latitude},${latLng.longitude}');
    }
  }


  Future<void> addNewPont(String name, String desc,  String time, String latLong) async {
    var usr = getUser();
    var grop = getGroup();

    var request = AddGatherPointRequest(
      userId: usr.uID.toString(),
      name: name,
      desc: desc,
      gCode: grop.gCode,
      gatherDate: time,
      latLong: latLong,
    );

    isLoading.value = true;
    isSuccess.value = false;
    mapRepository.addNewGatherPoint(RequestObj(value: request), callBack: ApiCallBack<String>(
            onSuccess: (p0) {
              isLoading.value = false;
              isSuccess.value = true;
              updateGatherPointExistence(isExist: true);

              Get.offAndToNamed(routeMapScreen);
            },
            onError: (msg) {
              CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
              isLoading.value = false;
              isSuccess.value = false;
            }
        )
    );
  }





// Future<void> exitGroup() async {
  //
  //   var usr = getUser();
  //   var grop = getGroup();
  //
  //   // openProgressDialog('Save');
  //   var request = AddGroupRequest(
  //       userId: usr.uID.toString(),
  //       gId: grop.gId,
  //       gCode: grop.gCode,
  //   );
  //
  //   groupRepository.exitGroup(RequestObj(value: request), callBack: ApiCallBack<String>(
  //       onSuccess: (p0) {
  //
  //         // saveGroup(p0.groupData!, false);
  //         // hideProgressDialog().then((value) {
  //         //   Get.offAndToNamed(routeMapScreen);
  //         // });
  //
  //         deleteGroup();
  //         CommonMethods.showMySnackBar(Get.overlayContext!, Text(p0));
  //
  //       },
  //       onError: (msg) {
  //         // isQrScanned = false;
  //         // hideProgressDialog();
  //         CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
  //       }
  //   )
  //   );
  // }



}