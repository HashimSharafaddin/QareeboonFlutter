import 'package:hajj_tracking_app/features/map/domain/request/add_gather_point_request.dart';
import 'package:hajj_tracking_app/features/map/domain/request/save_gps_request.dart';
import 'package:hajj_tracking_app/features/map/domain/response/curr_locations_response.dart';
import '../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../core/domain/utils/request_obj.dart';

abstract class MapRepository {


  Future<void> sendCurrentLocation(RequestObj<SaveGpsPointRequest> request, {ApiCallBack<CurrentLocationsResponse>? callBack});

  Future<void> addNewGatherPoint(RequestObj<AddGatherPointRequest> request, {ApiCallBack<String>? callBack});

  Future<void> updateGatherPoint(RequestObj<AddGatherPointRequest> request, {ApiCallBack<String>? callBack});


}
