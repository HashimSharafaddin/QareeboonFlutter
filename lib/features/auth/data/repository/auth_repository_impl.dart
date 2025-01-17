import 'package:hajj_tracking_app/core/domain/utils/base_response.dart';
import '../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../core/data/data_source/network/end_points.dart';
import '../../../../core/data/data_source/network/request_manager.dart';
import '../../../../core/domain/utils/request_obj.dart';
import '../../../../core/domain/utils/result.dart';
import '../../domain/repo/auth_repository.dart';
import '../../domain/request/user_data_request.dart';
import '../../domain/response/user_data_response.dart';



class AuthRepositoryImpl extends AuthRepository {
  RequestManager requestManager;


  AuthRepositoryImpl({required this.requestManager,});




  @override
  Future<void> register(RequestObj<UserDataRequest> request, {ApiCallBack<UserDataResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.register, request);

      if (res.status == Status.Completed) {
        var apiResponse1 = UserDataResponse.fromJson(res.myData);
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
  Future<void> checkLogin(RequestObj<UserDataRequest> request, {ApiCallBack<UserDataResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.checkLogin, request);

      if (res.status == Status.Completed) {
        var apiResponse1 = UserDataResponse.fromJson(res.myData);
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
