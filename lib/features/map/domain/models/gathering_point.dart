

class GatheringPointModel {
  String? id;
  String? pName;
  String? pDescription;
  String? confirmFlag;
  String? latitude;
  String? longitude;
  String? gCode;
  String? gatheringDate;
  String? createDate;
  // String? gender;
  // String? mobile;
  // String? gpsDate;
  // String? creatorFlag;
  // bool   isOnline;



  GatheringPointModel({
    this.id,
    this.pName,
    this.pDescription,
    this.confirmFlag,
    this.latitude,
    this.longitude,
    this.gCode,
    this.createDate,
    this.gatheringDate,

    // this.gender,
    // this.mobile,
    // this.gpsDate,
    // this.creatorFlag,
    // this.isOnline = false
  });

  factory GatheringPointModel.fromJson(Map<String, dynamic> json) {
    return GatheringPointModel(
      id: json["id"],
      pName: json["pName"],
      pDescription: json["pDescription"] ,
      confirmFlag: json["confirmFlag"] ?? "",
      latitude: json["latitude"] ?? "",
      longitude: json["longitude"] ?? "",
      gCode: json["gCode"] ?? "",
      createDate: json["createDate"] ?? "",
      gatheringDate: json["gatheringDate"] ?? "1",

      // gender: json["gender"] ?? "",
      // mobile: json["mobile"] ?? "",
      // gpsDate: json["gpsDate"] ?? "",
      // creatorFlag: json["creatorFlag"] ?? "",
      // isOnline: json["online"] ?? false,
    );
  }

}
