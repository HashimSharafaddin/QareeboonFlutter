import 'dart:async';
import 'package:flutter/material.dart';
 import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/message_model.dart';
import 'package:hajj_tracking_app/features/groups/domain/repo/groups_repository.dart';
import 'package:hajj_tracking_app/features/groups/domain/request/send_message_request.dart';
import 'package:hajj_tracking_app/features/map/domain/models/current_location.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import '../../../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../../../core/domain/utils/request_obj.dart';
import '../../../../../../utils/common_methods.dart';
import '../../../domain/request/add_group_request.dart';
import '../../../domain/response/group_response.dart';
import '../../../domain/response/message_list_response.dart';


class MessagingController extends GetxController {

  GroupsRepository repository;

  MessagingController({required this.repository});



  @override
  void onReady() {
    super.onReady();
    getGroupMembersFromServer();
    getMessagesFromServer();
  }


  static int inboxMsg = 0;
  static int sentMsg = 1;



  var isDataLoading = false.obs;
  var isSuccess = false.obs;

  var membersList = RxList<CurrentLocationModel>();
  var selectedMember = Rxn<CurrentLocationModel>();

  onMemberSelected(CurrentLocationModel model){
    selectedMember.value = model;
  }



  Future<void> getGroupMembersFromServer() async {
    var grop = getGroup();
    var usr = getUser();

    // isDataLoading.value= true;

    var request = AddGroupRequest(
        gCode: grop.gCode,
        userId: usr.uID.toString()
    );

    repository.getGroupInfo(RequestObj(value: request), callBack: ApiCallBack<GroupDataResponse>(
            onSuccess: (p0) {
              var currList = p0.locationsList!;

              membersList.clear();
              membersList.addAll(currList);

              // isCreator.value = (p0.groupData!.createdUserID=='${usr.uID}');
              // isDataLoading.value= false;
            },
            onError: (msg) {
              if(msg.ErrNo==5){ }
              else CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
              // isDataLoading.value= false;
            })
    );
  }


//////////////////////////////////////////////////////////////////////////////////////


  RxInt selectedTab = 0.obs;

  RxBool isFabVisible = true.obs;

  changeMessagesTab(int tab) {
    selectedTab.value = tab;
    getFilteredData();
  }


  var allMessagesList = RxList<MessageModel>();


  Future<void> getMessagesFromServer() async {

    var grop = getGroup();
    var usr = getUser();

    isDataLoading.value= true;
    isDataLoading.value= true;

    var request = SendMessageRequest(
        gCode: grop.gCode,
        userId: usr.uID.toString()
    );


    // membersList.clear();
    // membersList.addAll(getMembersList());
    //
    // allMessagesList.clear();
    // allMessagesList.addAll(getMsgList());
    // getFilteredData();
    // // CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
    // isDataLoading.value= false;
    // isSuccess.value= true;


    //
    repository.getMessagesList(RequestObj(value: request), callBack: ApiCallBack<MessageListResponse>(
            onSuccess: (p0) {
              var msgList = p0.messagesList!;

              allMessagesList.clear();
              allMessagesList.addAll(msgList);
              getFilteredData();

              isDataLoading.value= false;
              isSuccess.value= true;
            },
            onError: (msg) {
              allMessagesList.clear();
              // allMessagesList.addAll(getMsgList());
              // CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
              isDataLoading.value= false;
              isSuccess.value= true;

            }
            )
    );
  }


  var filteredMessagesList = <MessageModel>[].obs;

  getFilteredData() {
    if (selectedTab.value == inboxMsg) {
      filteredMessagesList.assignAll(allMessagesList.where((element) => element.msgType == 'inbox').toList());
      update();
    }
    else if (selectedTab.value == sentMsg) {
      filteredMessagesList.assignAll(allMessagesList.where((element) => element.msgType == 'sent').toList());
      update();
    }
  }




////////////////////////////////////////////////////////////////////////////////////////////


  var sendMessageSuccess = false.obs;
  var isMessageSending = false.obs;


  Future<void> sendMessage(String title, String body, String toMemberId) async {

    var grop = getGroup();
    var usr = getUser();

    sendMessageSuccess.value= false;
    isMessageSending.value= true;

    var request = SendMessageRequest(
      gCode: grop.gCode,
      userId: usr.uID.toString(),
      title: title,
      body: body,
      toMember: toMemberId
    );

    repository.sendMessage(RequestObj(value: request), callBack: ApiCallBack<String>(
            onSuccess: (p0) {

              CommonMethods.showMySnackBar(Get.overlayContext!, Text(p0));
              isMessageSending.value= false;
              sendMessageSuccess.value= true;

              // getMessagesFromServer();

            },
            onError: (msg) {
              CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
              isMessageSending.value= false;
              sendMessageSuccess.value= false;
            }
            )
    );
  }


///////////////////////////////////////////////////////////////////////////////////////

  Future<void> updateMessageStatus(String msgID) async {
    var grop = getGroup();
    var usr = getUser();

    var request = SendMessageRequest(
      gCode: grop.gCode,
      userId: usr.uID.toString(),
      msgID: msgID,
      status: '1'
    );

    repository.updateMessage(RequestObj(value: request), callBack: ApiCallBack<String>(
            onSuccess: (p0) {

              for(MessageModel model in allMessagesList){
                if(model.msgID==msgID){
                  model.status='1';
                  model.isNew = false;
                }
              }
              getFilteredData();

            },
            onError: (msg) {
              // CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
              // isDataLoading.value= false;
            }
            )
    );
  }



  List<MessageModel> getMsgList(){
    return [
      MessageModel(body: 'message sd;fhaskfhjkajlhflkdhvglksjfbjv  dsjv jk;sdfo k;okv dksdf;; k dsakflkcpoewipouj bsaoifcpo sajcvlsja adoipowipoicfhjadoid hj sjka;v jap;sdo joswjcpoaj bodt', title: 'title', msgID: '1', msgDate: '15/1/2025', isNew: true, msgType: 'sent', status: '0', fromMemberName: 'mohammed', toMemberName: 'ali'),
      MessageModel(body: 'Some body', title: 'hii', msgID: '2', msgDate: '15/1/2025', isNew: true, msgType: 'inbox', status: '0', fromMemberName: 'Saleh', toMemberName: 'mohammed'),
      MessageModel(body: 'message', title: 'hello', msgID: '3', msgDate: '13/1/2025', isNew: false, msgType: 'sent', status: '1', fromMemberName: 'mohammed', toMemberName: 'Saleh')
    ];
  }


  List<CurrentLocationModel> getMembersList(){
    return [
      CurrentLocationModel(userID: '1', creatorFlag: '1', memberId: '5', userName: 'Ali'),
      CurrentLocationModel(userID: '2', creatorFlag: '0',       memberId: '10', userName: 'Saleh'),
      CurrentLocationModel(userID: '3', creatorFlag: '0',       memberId: '11', userName: 'Ahmed',)
    ];
  }


}