
import '../../../../core/domain/utils/serializable.dart';

class AddGroupRequest implements Serializable {
  final String? gName;
  final String? gCode;
  String? latLong;
  String? gDesc;
  String? userId;
  String? circleArea;
  String? gId;
  String? groupType  ;
  String? currentStep;



  AddGroupRequest({
    this.gName,
    this.gCode,
    this.latLong,
    this.userId,
    this.gDesc,
    this.circleArea,
    this.gId,
    this.groupType  ,
    this.currentStep,
  });


  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (gName != null) json["gName"] = gName;
    if (userId != null) json["userId"] = userId;
    if (gCode != null) json["gCode"] = gCode;
    if (latLong != null) json["latLong"] = latLong;
    if (gDesc != null) json["gDesc"] = gDesc;
    if (circleArea != null) json["circleArea"] = circleArea;
    if (gId != null) json["gId"] = gId;
    if (groupType   != null) json["groupType"] = groupType  ;
    if (currentStep != null) json["currentStep"] = currentStep;

    return json;
  }

}
