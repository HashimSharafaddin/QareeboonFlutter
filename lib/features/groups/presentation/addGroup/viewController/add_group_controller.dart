import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/app_routes.dart';
import 'package:hajj_tracking_app/config/strings.dart';
import 'package:hajj_tracking_app/features/groups/domain/request/add_group_request.dart';
import 'package:hajj_tracking_app/features/groups/domain/response/group_response.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../../core/domain/utils/request_obj.dart';
import '../../../../../core/representation/progress_dialog.dart';
import '../../../../../utils/common_methods.dart';
import '../../../domain/repo/groups_repository.dart';


class AddGroupController extends GetxController {


  SharedPreferences preferences;
  GroupsRepository groupRepository;

  AddGroupController({
    required this.groupRepository,
    required this.preferences});




  Future<void> startAddNewGroup(String name, String desc, String circleArea, String groupType) async {
     var currentPosition = await getCurrentLocationPosition(Get.overlayContext!);
    if(currentPosition!=null){
      addNewGroup(name, desc,  '${currentPosition.latitude},${currentPosition.longitude}',circleArea, groupType);
    }

  }


  Future<void> addNewGroup(String name, String desc,  String latLong, String circleArea, String groupType) async {
    var usr = getUser();
    openProgressDialog(Strings.addGroup);
    var request = AddGroupRequest(
      userId: usr.uID.toString(),
      gName: name,
      gDesc: desc,
      circleArea: circleArea,
      latLong: latLong,
      groupType: groupType,
      currentStep: '1'
    );
    groupRepository.addNewGroup(RequestObj(value: request), callBack: ApiCallBack<GroupDataResponse>(
            onSuccess: (p0) {
              saveGroup(p0.groupData!, true);
              hideProgressDialog().then((value) {
                Get.offAndToNamed(routeMapScreen);
              });
           },
            onError: (msg) {
              hideProgressDialog();
              CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
            }
        )
    );
  }

/////////////////////////////////////////////////////////////////////////////////////////


  var isQrScanned = false.obs;
  var joinedSuccess = false.obs;

  onQrScanned(String qrValue) async {
    Map valueMap = json.decode(qrValue);
    String gId = valueMap['gId'];
    String gCode = valueMap['gCode'];

    isQrScanned.value = true;

    if(gId.isNotEmpty && gCode.isNotEmpty){
      var currentPosition = await getCurrentLocationPosition(Get.overlayContext!);
      if(currentPosition!=null){
        joinGroup(gId, gCode,  '${currentPosition.latitude},${currentPosition.longitude}');
      }
    }


  }




  Future<void> joinGroup(String gId, String gCode, String latLong) async {

    var usr = getUser();
    openProgressDialog(Strings.joinGroup);
    var request = AddGroupRequest(
        userId: usr.uID.toString(),
        gId: gId,
        gCode: gCode,
        latLong: latLong
    );

    groupRepository.joinGroup(RequestObj(value: request), callBack: ApiCallBack<GroupDataResponse>(
            onSuccess: (p0) {
              saveGroup(p0.groupData!, false);
              hideProgressDialog().then((value) {
                Get.back();
              });
            },
            onError: (msg) {
              // isQrScanned.value = false;
              hideProgressDialog();

              if(msg.ErrNo==7){
                 Get.back();
              }
              else {
                CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
              }
             }
        )
    );
  }



  Future<void> openProgressDialog(String? title) async {
    Get.dialog(
      barrierDismissible: false,
      ProgressDialog(title: title!),
      transitionCurve: Curves.easeInBack,
    );
  }

  Future<void> hideProgressDialog() async {
    if(Get.isDialogOpen!) {
      Get.back();
    }
  }



}