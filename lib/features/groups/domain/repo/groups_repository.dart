import 'package:hajj_tracking_app/features/groups/domain/request/add_group_request.dart';
import 'package:hajj_tracking_app/features/groups/domain/response/message_list_response.dart';
import '../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../core/domain/utils/request_obj.dart';
import '../request/send_message_request.dart';
import '../response/group_response.dart';

abstract class GroupsRepository {


  Future<void> addNewGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<GroupDataResponse>? callBack});
  Future<void> joinGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<GroupDataResponse>? callBack});

  Future<void> getGroupInfo(RequestObj<AddGroupRequest> request, {ApiCallBack<GroupDataResponse>? callBack});
  Future<void> editGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<GroupDataResponse>? callBack});


  Future<void> deleteGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<String>? callBack});
  Future<void> exitGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<String>? callBack});



//////////////////////////////////////////////////////////////

  Future<void> sendMessage(RequestObj<SendMessageRequest> request, {ApiCallBack<String>? callBack});
  Future<void> updateMessage(RequestObj<SendMessageRequest> request, {ApiCallBack<String>? callBack});
  Future<void> getMessagesList(RequestObj<SendMessageRequest> request, {ApiCallBack<MessageListResponse>? callBack});



}
