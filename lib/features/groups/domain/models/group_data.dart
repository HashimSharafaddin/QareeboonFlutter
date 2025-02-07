
class GroupDataModel {

  String? gId;
  String? gCode;
  String? gName;
  String? gDesc;
  String? circleArea ;
  String? createdUserID;
  String? createdUserName;
  String? membersCount;
  String? createDate;
  String? qrCode;
  String? groupType;
  String? groupTypeName;
  String? currentStep;
  bool?   isActive;


  GroupDataModel({
    this.gId,
    this.gCode,
    this.circleArea,
    this.createdUserID,
    this.gName,
    this.gDesc,
    this.createdUserName,
    this.createDate,
    this.membersCount,
    this.qrCode,
    this.groupType,
    this.groupTypeName,
    this.currentStep,
    this.isActive
  });

  factory GroupDataModel.fromJson(Map<String, dynamic> json) {
    return GroupDataModel(
      gId: json["gId"],
      gCode: json["gCode"],
      circleArea: json["circleArea"] ?? '50',
      createdUserID: json["createdUserID"] ?? "",
      gName:  json["gName"] ?? "",
      gDesc: json["gDesc"] ?? "",
      createdUserName: json["createdUserName"] ?? "",
      membersCount: json["membersCount"] ?? "1",
      createDate: json["createDate"] ?? "1",
      qrCode: json["qr"] ?? "",
      groupType: json["groupType"] ?? "",
      groupTypeName: json["groupTypeName"] ?? "",
      currentStep: json["currentStep"] ?? "",
      isActive: json["isActive"] ?? false,
    );
  }

}
