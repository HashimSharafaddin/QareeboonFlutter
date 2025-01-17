
import '../../../../core/domain/utils/serializable.dart';

class SaveGpsPointRequest implements Serializable {
  final String? LanguageID;
  final String? gCode;
  String? latLong;
  String? pointDesc;
  String? userId;
  String? batteryLevel;



  SaveGpsPointRequest({
    this.LanguageID,
    this.gCode,
    this.latLong,
    this.userId,
    this.pointDesc,
    this.batteryLevel,
  });


  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (LanguageID != null) json["LanguageID"] = LanguageID;
    if (userId != null) json["userId"] = userId;
    if (gCode != null) json["gCode"] = gCode;
    if (latLong != null) json["latLong"] = latLong;
    if (pointDesc != null) json["pointDesc"] = pointDesc;
    if (batteryLevel != null) json["batLevel"] = batteryLevel;
    return json;
  }

}
