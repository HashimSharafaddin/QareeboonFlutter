

class CurrentLocationModel {
  String? userID;
  String? userName;
  String? memberId;
  String? userImg;
  String? latitude;
  String? longitude;
  String? pointDesc;
  String? isInsideCircleFlag;
  String? age;
  String? gender;
  String? mobile;
  String? gpsDate;
  String? creatorFlag;
  String? batteryLevel;
  bool   isOnline;



  CurrentLocationModel({
    this.userID,
    this.userName,
    this.memberId,
    this.userImg,
    this.latitude,
    this.longitude,
    this.pointDesc,
    this.age,
    this.gender,
    this.mobile,
    this.gpsDate,
    this.creatorFlag,
    this.isInsideCircleFlag,
    this.batteryLevel,
    this.isOnline = false
  });

  factory CurrentLocationModel.fromJson(Map<String, dynamic> json) {
    return CurrentLocationModel(
      userID: json["userID"],
      userName: json["userName"],
      memberId: json["memberId"] ,
      userImg: json["userImg"] ?? "",
      latitude: json["latitude"] ?? "",
      longitude: json["longitude"] ?? "",
      pointDesc: json["pointDesc"] ?? "",
      age: json["age"] ?? "",
      gender: json["gender"] ?? "",
      mobile: json["mobile"] ?? "",
      gpsDate: json["gpsDate"] ?? "",
      creatorFlag: json["creatorFlag"] ?? "",
      isInsideCircleFlag: json["isInsideCircleFlag"] ?? "1",
      batteryLevel: json["batteryLevel"] ?? "50",
      isOnline: json["online"] ?? false,
    );
  }

}
