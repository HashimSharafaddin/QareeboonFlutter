
class CurrentLocationCircleModel {

  String? gId;
  String? gCode;
  String? circleArea ;
  String? latitude;
  String? longitude;
  String? membersCount;
  String? groupType;
  String? currentStep;



  CurrentLocationCircleModel({
    this.gId,
    this.gCode,
    this.circleArea,
    this.latitude,
    this.longitude,
    this.membersCount,
    this.groupType,
    this.currentStep,

  });

  factory CurrentLocationCircleModel.fromJson(Map<String, dynamic> json) {
    return CurrentLocationCircleModel(
      gId: json["gId"],
      gCode: json["gCode"],
      circleArea: json["circleArea"] ,
      latitude: json["latitude"] ?? "",
      longitude: json["longitude"] ?? "",
      groupType: json["groupType"] ?? "",
      currentStep: json["currentStep"] ?? "",
      membersCount: json["membersCount"] ?? "1",
    );
  }

}
