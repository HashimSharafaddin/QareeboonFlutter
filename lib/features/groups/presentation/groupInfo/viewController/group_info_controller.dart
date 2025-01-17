import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/group_data.dart';
import 'package:hajj_tracking_app/features/groups/domain/repo/groups_repository.dart';
import 'package:hajj_tracking_app/features/groups/domain/request/add_group_request.dart';
import 'package:hajj_tracking_app/features/groups/domain/response/group_response.dart';
import 'package:hajj_tracking_app/features/map/domain/models/current_location.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../../core/domain/utils/request_obj.dart';
import '../../../../../utils/common_methods.dart';


class GroupInfoController extends GetxController {

  GroupsRepository groupRepository;
  GroupInfoController({required this.groupRepository});


  SharedPreferences preferences = Get.find();

  @override
  void onReady() {
    super.onReady();
    isCreator.value = preferences.getBool(isUserGroupCreatorPref) ?? false;
    getGroupInfoFromServer();
  }



  var isCreator = false.obs;
  var isDataLoading = false.obs;


  var membersList = RxList<CurrentLocationModel>();
  var groupData = Rxn<GroupDataModel>();




  Future<void> getGroupInfoFromServer() async {

    var grop = getGroup();
    var usr = getUser();


    isDataLoading.value= true;

    var request = AddGroupRequest(
      gCode: grop.gCode,
      userId: usr.uID.toString()
    );

    groupRepository.getGroupInfo(RequestObj(value: request),
        callBack: ApiCallBack<GroupDataResponse>(
            onSuccess: (p0) {
              var currList = p0.locationsList!;
              groupData.value = p0.groupData;membersList.clear();
              membersList.addAll(currList);

              isCreator.value = (p0.groupData!.createdUserID=='${usr.uID}');
              isDataLoading.value= false;
            },
            onError: (msg) {
              if(msg.ErrNo==5){ }
              else CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
              isDataLoading.value= false;
            })
    );
  }




}