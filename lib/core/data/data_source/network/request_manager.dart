import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../config/strings.dart';
import '../../../domain/utils/base_response.dart';
import '../../../domain/utils/request_obj.dart';
import '../../../domain/utils/result.dart';
import '../../api_client/dio_client.dart';


class RequestManager {
  Api api;

  RequestManager._init(this.api);
  static RequestManager? instance;

  // Factory constructor with parameters
  factory RequestManager({required Api api}) {
    instance = RequestManager._init(api);
    return instance!; // Return singleton instance
  }

  Future<BaseResponse> POST(String endPoint, RequestObj<dynamic> requestObj) async {
    BaseResponse object = BaseResponse(
        status: Status.Loading,
        myData: null,
        result: Result(ErrMsg: '', ErrNo: 555));

    try {
      var response = await api.dio.post('$endPoint',
          data: jsonEncode(requestObj.toJson()));

      if (response.statusCode == 200) {
        var response2 = response.data;
        var receivedData = response2['Data'] ;

        if (response2['_status']['errorNo'] == 0) {
          object = BaseResponse(
              status: Status.Completed,
              myData: receivedData,
              result: Result.fromJson(response2['_status']));
        }
        else { // _ErrNo != 0
          var r = Result.fromJson(response2['_status']);
          object = BaseResponse(
              status: Status.Error,
              myData: null,
              result: Result(
                  ErrMsg: r.ErrMsg,
                  ErrNo: r.ErrNo));
        }
      }
      else {// code != 200
        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result: Result(
                ErrMsg: response.statusMessage.toString(),
                ErrNo: response.statusCode!));
      }
    }

    on DioException catch (e, s)  {
      final msg = e.message ?? '';
      if (msg.contains('Network is unreachable') ||
          msg.contains('SocketException')) {
        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result: Result(
                ErrMsg: ErrorMessages.getErrorMessage(msg, 14).toString(),
                ErrNo: 14));
      }
      else if (msg.contains('time')) {
        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result: Result(
                ErrMsg: ErrorMessages.getErrorMessage(msg, 522).toString(),
                ErrNo: 522));
      }
      else {
        var errMsg = e.response != null ? e.response!.statusMessage.toString() : "";
        var errNo = e.response != null ? e.response!.statusCode : 105;

        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result:
                Result(
                    ErrMsg: ErrorMessages.getErrorMessage(errMsg, errNo!).toString(),
                    ErrNo: errNo));
      }
    }

    return object;
  }


}

////////////////////////////////////////////////////////////////////////////////////////////////////

class ErrorMessages {
  static String? getErrorMessage(String errorMsg, int errorNo) {
    switch (errorNo) {
      case 1:
        return tr(Strings.noData);
      case 105:
        return tr(Strings.errorOccurred);
      case 522:
      case 14:
        return tr(Strings.timeOut);

      default:
        return errorMsg;
    }
  }
}
