

import 'package:hajj_tracking_app/core/domain/utils/result.dart';

class BaseResponse<T> {
  Status status;
  T? myData;
  Result result;

  BaseResponse({required this.status, this.myData, required this.result});
}

enum Status { Loading, Completed, Error }
