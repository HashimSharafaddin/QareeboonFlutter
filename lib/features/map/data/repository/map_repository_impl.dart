import 'package:hajj_tracking_app/features/map/domain/request/save_gps_request.dart';
import 'package:hajj_tracking_app/core/domain/utils/base_response.dart';
import 'package:hajj_tracking_app/features/map/domain/response/curr_locations_response.dart';
import '../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../core/data/data_source/network/end_points.dart';
import '../../../../core/data/data_source/network/request_manager.dart';
import '../../../../core/domain/utils/request_obj.dart';
import '../../../../core/domain/utils/result.dart';
import '../../domain/repo/map_repository.dart';
import '../../domain/request/add_gather_point_request.dart';



class MapRepositoryImpl extends MapRepository {
  RequestManager requestManager;


  MapRepositoryImpl({required this.requestManager,});



  @override
  Future<void> sendCurrentLocation(RequestObj<SaveGpsPointRequest> request,
      {ApiCallBack<CurrentLocationsResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.saveGpsPoint, request);

      if (res.status == Status.Completed) {
        var apiResponse1 = CurrentLocationsResponse.fromJson(res.myData);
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
  Future<void> addNewGatherPoint(RequestObj<AddGatherPointRequest> request, {ApiCallBack<String>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.addNewGatherPoint, request);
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
  Future<void> updateGatherPoint(RequestObj<AddGatherPointRequest> request, {ApiCallBack<String>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.updateGatherPoint, request);
      if (res.status == Status.Completed) {
        callBack?.onSuccess(res.result.ErrMsg);
      }
      else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    }
    on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }
  }
}
