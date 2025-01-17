
import '../../../../core/domain/utils/serializable.dart';

class SendMessageRequest implements Serializable {
  
  String? msgID;
  String? gCode;
  String? fMember;
  String? toMember;
  String? title;
  String? gId;
  String? body  ;
  String? userId;
  String? status;



  SendMessageRequest({
    this.msgID,
    this.gCode,
    this.fMember,
    this.userId,
    this.toMember,
    this.title,
    this.gId,
    this.body  ,
    this.status,
  });


  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (msgID != null) json["msgID"] = msgID;
    if (userId != null) json["userId"] = userId;
    if (gCode != null) json["gCode"] = gCode;
    if (fMember != null) json["fMember"] = fMember;
    if (toMember != null) json["toMember"] = toMember;
    if (title != null) json["title"] = title;
    if (gId != null) json["gId"] = gId;
    if (body   != null) json["body"] = body  ;
    if (status != null) json["status"] = status;

    return json;
  }

}
