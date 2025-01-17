import 'package:hajj_tracking_app/core/domain/utils/serializable.dart';

class Result implements Serializable {
  String ErrMsg;
  int ErrNo;

  Result({required this.ErrMsg, required this.ErrNo});

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      ErrMsg: json["errorMsg"] as String,
      ErrNo: json["errorNo"] as int,
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        "errorMsg": this.ErrMsg,
        "errorNo": this.ErrNo,
      };
}
