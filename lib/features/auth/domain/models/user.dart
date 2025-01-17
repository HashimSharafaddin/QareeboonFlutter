
class UserModel {

  int uID;
  String? username;
  String? email;
  String? firstName;
  String? lastName;
  String? mobile;
  String? gender;
  String? age;
  String? userImgFileName;




  UserModel({
    required this.uID,
    this.username,
    this.email,
    this.firstName,
    this.lastName,
    this.mobile,
    this.gender,
    this.age,
    this.userImgFileName,


  });


  factory UserModel.fromJson(Map<String, dynamic> json,) {

    return UserModel(
      uID  : json['id'] ?? '',
      username  : json['username'] ?? '',
      email  : json['email'] ?? '',
      firstName  : json['firstName'] ?? '',
      lastName  : json['lastName'] ?? '',
      mobile  : json['mobile'] ?? '',
      gender  : json['gender'] ?? '',
      age  : json['age'] ?? '',
      userImgFileName  : json['userImgFileName'] ?? '',

    );
  }


  String fullName(){
    return '${firstName} ${lastName}';
  }

}
