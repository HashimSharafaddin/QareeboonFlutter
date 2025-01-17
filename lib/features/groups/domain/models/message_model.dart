
class MessageModel {

  String? msgID;
  String? gCode;
  String? fromUserId;
  String? toUserId;
  String? title ;
  String? body;
  String? fromMemberID;
  String? fromMemberName;
  String? toMemberId;
  String? toMemberName;
  String? msgType;
  String? status;
  String? msgDate;  // -> sent - inbox
  bool?   isNew;


  MessageModel({
    this.msgID,
    this.gCode,
    this.title,
    this.body,
    this.fromUserId,
    this.toUserId,
    this.fromMemberID,
    this.toMemberId,
    this.fromMemberName,
    this.toMemberName,
    this.msgType,
    this.status,
    this.msgDate,
    this.isNew
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      msgID: json["msgID"],
      gCode: json["gCode"],
      title: json["title"] ,
      body: json["body"] ?? "",
      fromUserId:  json["fromUserId"] ?? "",
      toUserId: json["toUserId"] ?? "",
      fromMemberID: json["fromMemberID"] ?? "",
      fromMemberName: json["fromMemberName"] ?? "1",
      toMemberId: json["toMemberId"] ?? "1",
      toMemberName: json["toMemberName"] ?? "",
      msgType: json["msgType"] ?? "",
      status: json["status"] ?? "",
      msgDate: json["msgDate"] ?? "",
      isNew: json["isNew"] ?? false,
    );
  }


  

  




}
