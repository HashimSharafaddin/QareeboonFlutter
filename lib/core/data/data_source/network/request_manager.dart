import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as myGet;
import '../../../../config/constants.dart';
import '../../../domain/utils/base_response.dart';
import '../../../domain/utils/request_obj.dart';
import '../../../domain/utils/result.dart';
import 'client/dio_client.dart';

import 'dart:io';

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
      var response = await api.dio.post('$webServiceName$endPoint',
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

    on DioError catch (e, s)  {
      if (e.message.contains('Network is unreachable') ||
          e.message.contains('SocketException')) {
        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result: Result(
                ErrMsg: ErrorMessages.getErrorMessage(e.message, 14).toString(),
                ErrNo: 14));
      }
      else if (e.message.contains('time')) {
        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result: Result(
                ErrMsg: ErrorMessages.getErrorMessage(e.message, 522).toString(),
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

  // Future<BaseResponse> GET(String endPoint, String query) async {
  //   BaseResponse object = BaseResponse(
  //       status: Status.Loading,
  //       myData: null,
  //       result: Result(ErrMsg: '', ErrNo: 555));
  //
  //   try {
  //     var response = await api.dio.get('$webServiceName$endPoint$query');
  //
  //     if (response.statusCode == 200) {
  //       var response2 = response.data;
  //
  //       if (response2['_Result']['_ErrNo'] == 0) {
  //         object = BaseResponse(
  //             status: Status.Completed,
  //             myData: response2['SingleObjectHeader'] ?? response2['MultipleObjectHeader'],
  //             result: Result.fromJson(response2['_Result']));
  //       }
  //       else { // _ErrNo != 0
  //         var r = Result.fromJson(response2['_Result']);
  //         object = BaseResponse(
  //             status: Status.Error,
  //             myData: null,
  //             result: Result(
  //                 ErrMsg: ErrorMessages.getErrorMessage(r.ErrMsg, r.ErrNo).toString(),
  //                 ErrNo: r.ErrNo));
  //       }
  //     }
  //     else { // statusCode != 200
  //       object = BaseResponse(
  //           status: Status.Error,
  //           myData: null,
  //           result: Result(
  //               ErrMsg: ErrorMessages.getErrorMessage(response.statusMessage.toString(), response.statusCode!).toString(),
  //               ErrNo: response.statusCode!)
  //           );
  //     }
  //   }
  //   on DioError catch (e, s) {
  //     if (e.message.contains('Network is unreachable') ||
  //         e.message.contains('SocketException')) {
  //       object = BaseResponse(
  //           status: Status.Error,
  //           myData: null,
  //           result: Result(
  //               ErrMsg: ErrorMessages.getErrorMessage(e.message, 14).toString(),
  //               ErrNo: 14));
  //     }
  //     else if (e.message.contains('time')) {
  //       object = BaseResponse(
  //           status: Status.Error,
  //           myData: null,
  //           result: Result(
  //               ErrMsg:
  //                   ErrorMessages.getErrorMessage(e.message, 522).toString(),
  //               ErrNo: 522));
  //     }
  //     else {
  //       var errMsg =
  //           e.response != null ? e.response!.statusMessage.toString() : "";
  //       var errNo = e.response != null ? e.response!.statusCode : 105;
  //
  //       object = BaseResponse(
  //           status: Status.Error,
  //           myData: null,
  //           result: Result(
  //               ErrMsg: ErrorMessages.getErrorMessage(errMsg, errNo!).toString(),
  //               ErrNo: errNo)
  //           // Result(ErrMsg:  ErrorMessages.getErrorMessage(e.message, 105).toString(),ErrNo:  105)
  //           );
  //     }
  //   }
  //
  //   return object;
  // }


  // Future<BaseResponse> saveImages(String endPoint, File imageFile, String fileName) async {
  //   BaseResponse object = BaseResponse(
  //       status: Status.Loading,
  //       myData: null,
  //       result: Result(ErrMsg: '', ErrNo: 555));
  //
  //   try {
  //
  //     final fileStream = imageFile.openRead();
  //     final length = await imageFile.length();
  //
  //     // Create FormData with a stream-based MultipartFile
  //     FormData formData = FormData.fromMap({
  //       'stream': MultipartFile(
  //         fileStream,
  //         length,
  //        filename: fileName,
  //       ),
  //     });
  //
  //     var dio =  api.dio;
  //
  //     var response = await dio.post('$webServiceName$endPoint',
  //       data: formData,
  //       options: Options(
  //         headers: {
  //           'Content-Type': 'multipart/form-data', // Ensure it's set to multipart/form-data
  //         },
  //       )
  //     );
  //
  //     if (response.statusCode == 200) {
  //       var response2 = response.data;
  //
  //       if (response2['_Result']['_ErrNo'] == 0) {
  //         object = BaseResponse(
  //             status: Status.Completed,
  //             myData: response2['SingleObjectHeader'] ?? response2['MultipleObjectHeader'],
  //             result: Result.fromJson(response2['_Result']));
  //       }
  //       else { // _ErrNo != 0
  //         var r = Result.fromJson(response2['_Result']);
  //         object = BaseResponse(
  //             status: Status.Error,
  //             myData: null,
  //             result: Result(
  //                 ErrMsg: ErrorMessages.getErrorMessage(r.ErrMsg, r.ErrNo).toString(),
  //                 ErrNo: r.ErrNo));
  //       }
  //     }
  //     else { // statusCode != 200
  //       object = BaseResponse(
  //           status: Status.Error,
  //           myData: null,
  //           result: Result(
  //               ErrMsg: ErrorMessages.getErrorMessage(response.statusMessage.toString(), response.statusCode!).toString(),
  //               ErrNo: response.statusCode!)
  //           );
  //     }
  //   }
  //   on DioError catch (e, s) {
  //     if (e.message.contains('Network is unreachable') ||
  //         e.message.contains('SocketException')) {
  //       object = BaseResponse(
  //           status: Status.Error,
  //           myData: null,
  //           result: Result(
  //               ErrMsg: ErrorMessages.getErrorMessage(e.message, 14).toString(),
  //               ErrNo: 14));
  //     }
  //     else if (e.message.contains('time')) {
  //       object = BaseResponse(
  //           status: Status.Error,
  //           myData: null,
  //           result: Result(
  //               ErrMsg:
  //                   ErrorMessages.getErrorMessage(e.message, 522).toString(),
  //               ErrNo: 522));
  //     }
  //     else {
  //       var errMsg =
  //           e.response != null ? e.response!.statusMessage.toString() : "";
  //       var errNo = e.response != null ? e.response!.statusCode : 105;
  //
  //       object = BaseResponse(
  //           status: Status.Error,
  //           myData: null,
  //           result: Result(
  //               ErrMsg: ErrorMessages.getErrorMessage(errMsg, errNo!).toString(),
  //               ErrNo: errNo)
  //           // Result(ErrMsg:  ErrorMessages.getErrorMessage(e.message, 105).toString(),ErrNo:  105)
  //           );
  //     }
  //   }
  //
  //   return object;
  // }
}

////////////////////////////////////////////////////////////////////////////////////////////////////

class ErrorMessages {
  static String? getErrorMessage(String errorMsg, int errorNo) {
    switch (errorNo) {
      case 1:
        return
          "no_data_found";
          // AppLocalizations.of(myGet.Get.overlayContext as BuildContext)
          //   ?.no_data_found;

      case 105:
        return
          // AppLocalizations.of(myGet.Get.overlayContext as BuildContext)
          //   ?.error_occured;

          "error_occured";

      // case 100:
      //   return AppLocalizations.of(Get.overlayContext as BuildContext)?.couldnt_reach_server;

      case 522:
        return "time_out";

    // AppLocalizations.of(myGet.Get.overlayContext as BuildContext)
          //   ?.time_out;

      case 14:
        return
          "time_out";
          // AppLocalizations.of(myGet.Get.overlayContext as BuildContext)
          //   ?.no_internet_connection;

      case 401:
        return "token invalid";

      default:
        return errorMsg;
    }
  }
}
