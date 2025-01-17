
import '../../../../core/domain/utils/serializable.dart';

class AddGatherPointRequest implements Serializable {
  String? name;
  String? gCode;
  String? latLong;
  String? desc;
  String? userId;
  String? gatherDate;
  String? gatheringPointId;
  String? confirmFlag;



  AddGatherPointRequest({
    this.name,
    this.gCode,
    this.latLong,
    this.userId,
    this.desc,
    this.gatherDate,
    this.gatheringPointId,
    this.confirmFlag,
  });


  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (name != null) json["name"] = name;
    if (userId != null) json["userId"] = userId;
    if (gCode != null) json["gCode"] = gCode;
    if (latLong != null) json["latLong"] = latLong;
    if (desc != null) json["desc"] = desc;
    if (gatherDate != null) json["gatherDate"] = gatherDate;
    if (gatheringPointId != null) json["gatheringPointId"] = gatheringPointId;
    if (confirmFlag != null) json["confirmFlag"] = confirmFlag;

    return json;
  }
}
