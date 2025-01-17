
import '../../../../core/domain/utils/serializable.dart';

class UserDataRequest implements Serializable {
  final String? firstName;
  final String? lastName;
  String? mobile;
  String? email;
  String? userId;
  String? gender;
  String? age;
  String? password;
  String? firebaseToken;
  String? username;




  UserDataRequest({
    this.firstName,
    this.lastName,
    this.mobile,
    this.userId,
    this.email,
    this.gender,
    this.age,
    this.password,
    this.firebaseToken,
    this.username,
  });


  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (firstName != null) json["u_first_name"] = firstName;
    if (userId != null) json["userId"] = userId;
    if (lastName != null) json["u_last_name"] = lastName;
    if (mobile != null) json["mobile"] = mobile;
    if (email != null) json["email"] = email;
    if (gender != null) json["u_gender"] = gender;
    if (age != null) json["u_age"] = age;
    if (password != null) json["password"] = password;
    if (firebaseToken != null) json["firebaseToken"] = firebaseToken;
    if (username != null) json["username"] = username;
    return json;
  }

}
