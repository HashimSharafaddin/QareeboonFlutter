

import 'package:hajj_tracking_app/features/auth/domain/models/user.dart';

import '../../../groups/domain/models/group_data.dart';


class UserDataResponse {

  UserModel? userData;
  GroupDataModel? groupData;

  UserDataResponse({required this.userData,required this.groupData});

  factory UserDataResponse.fromJson(Map<String, dynamic> json) {
    return UserDataResponse(
      userData: json['userData'] == null ? null : UserModel?.fromJson(json['userData']),
      groupData: json['groupData'] == null ? null : GroupDataModel?.fromJson(json['groupData']),
    );
  }

}