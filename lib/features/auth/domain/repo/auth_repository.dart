import 'package:hajj_tracking_app/features/auth/domain/request/user_data_request.dart';
import 'package:hajj_tracking_app/features/auth/domain/response/user_data_response.dart';
import '../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../core/domain/utils/request_obj.dart';

abstract class AuthRepository {


  Future<void> register(RequestObj<UserDataRequest> request, {ApiCallBack<UserDataResponse>? callBack});



  Future<void> checkLogin(RequestObj<UserDataRequest> request, {ApiCallBack<UserDataResponse>? callBack});


// ////////////////////////////////////////////////////
//   Future<void> getRepresentativesLocations(MainRequest request,
//       {ApiCallBack<List<Representative>>? callBack});


}
