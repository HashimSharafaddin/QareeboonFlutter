import 'package:hajj_tracking_app/features/groups/domain/request/add_group_request.dart';
import 'package:hajj_tracking_app/features/groups/domain/request/send_message_request.dart';
import 'package:hajj_tracking_app/features/groups/domain/response/group_response.dart';
import 'package:hajj_tracking_app/core/domain/utils/base_response.dart';
import 'package:hajj_tracking_app/features/groups/domain/response/message_list_response.dart';
import '../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../core/data/data_source/network/end_points.dart';
import '../../../../core/data/data_source/network/request_manager.dart';
import '../../../../core/domain/utils/request_obj.dart';
import '../../../../core/domain/utils/result.dart';
import '../../domain/repo/groups_repository.dart';

class GroupsRepositoryImpl extends GroupsRepository {
  RequestManager requestManager;

  GroupsRepositoryImpl({required this.requestManager,});

  @override
  Future<void> addNewGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<GroupDataResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.addNewGroup, request);
      if (res.status == Status.Completed) {
        var apiResponse1 = GroupDataResponse.fromJson(res.myData);
        callBack?.onSuccess(apiResponse1);
      }
      else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    } on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }

  }



  @override
  Future<void> getGroupInfo(RequestObj<AddGroupRequest> request, {ApiCallBack<GroupDataResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.getGroupInfo, request);
      if (res.status == Status.Completed) {
        var apiResponse1 = GroupDataResponse.fromJson(res.myData);
        callBack?.onSuccess(apiResponse1);
      }
      else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    } on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }
  }

  @override
  Future<void> editGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<GroupDataResponse>? callBack}) async {
      try {
        BaseResponse res = await requestManager.POST(EndPoints.updateGroup, request);

        if (res.status == Status.Completed) {
          var apiResponse1 = GroupDataResponse.fromJson(res.myData);
          callBack?.onSuccess(apiResponse1);
        }
        else if (res.status == Status.Error) {
          callBack?.onError(res.result);
        }
      } on Exception catch (e) {
        callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
      }
  }

  @override
  Future<void> joinGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<GroupDataResponse>? callBack}) async {

      try {
        BaseResponse res = await requestManager.POST(EndPoints.joinGroup, request);

        if (res.status == Status.Completed) {
          var apiResponse1 = GroupDataResponse.fromJson(res.myData);
          callBack?.onSuccess(apiResponse1);
        }
        else if (res.status == Status.Error) {
          callBack?.onError(res.result);
        }
      } on Exception catch (e) {
        callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
      }

  }
  @override
  Future<void> deleteGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<String>? callBack}) async {
      try {
        BaseResponse res = await requestManager.POST(EndPoints.deleteGroup, request);
        if (res.status == Status.Completed) {
          callBack?.onSuccess(res.result.ErrMsg);
        }
        else if (res.status == Status.Error) {
          callBack?.onError(res.result);
        }
      } on Exception catch (e) {
        callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
      }

  }

  @override
  Future<void> exitGroup(RequestObj<AddGroupRequest> request, {ApiCallBack<String>? callBack}) async {

      try {
        BaseResponse res = await requestManager.POST(EndPoints.exitGroup, request);

        if (res.status == Status.Completed) {
          callBack?.onSuccess(res.result.ErrMsg);
        }
        else if (res.status == Status.Error) {
          callBack?.onError(res.result);
        }
      } on Exception catch (e) {
        callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
      }

  }


//////////////////////////////////////////////////////////////////



  @override
  Future<void> sendMessage(RequestObj<SendMessageRequest> request, {ApiCallBack<String>? callBack}) async {

      try {
        BaseResponse res = await requestManager.POST(EndPoints.sendMessage, request);

        if (res.status == Status.Completed) {
          callBack?.onSuccess(res.result.ErrMsg);
        }
        else if (res.status == Status.Error) {
          callBack?.onError(res.result);
        }
      } on Exception catch (e) {
        callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
      }
  }

  @override
  Future<void> updateMessage(RequestObj<SendMessageRequest> request, {ApiCallBack<String>? callBack}) async {

      try {
        BaseResponse res = await requestManager.POST(EndPoints.updateMessageStatus, request);

        if (res.status == Status.Completed) {
          callBack?.onSuccess(res.result.ErrMsg);
        }
        else if (res.status == Status.Error) {
          callBack?.onError(res.result);
        }
      } on Exception catch (e) {
        callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
      }
  }



  @override
  Future<void> getMessagesList(RequestObj<SendMessageRequest> request, {ApiCallBack<MessageListResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.getMessages, request);
      if (res.status == Status.Completed) {
        var apiResponse1 = MessageListResponse.fromJson(res.myData);
        callBack?.onSuccess(apiResponse1);
      }
      else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    } on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }
  }





}
