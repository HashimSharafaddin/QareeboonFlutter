

import 'package:hajj_tracking_app/features/groups/domain/models/group_data.dart';

import '../../../map/domain/models/current_location.dart';

class GroupDataResponse {

  GroupDataModel? groupData;
  List<CurrentLocationModel>? locationsList;

  GroupDataResponse({required this.groupData, required this.locationsList});

  factory GroupDataResponse.fromJson(Map<String, dynamic> json) {
    return GroupDataResponse(
      groupData: json['groupData'] == null ? null : GroupDataModel?.fromJson(json['groupData']),
      locationsList: json['groupMembers'] == null ? null : List.from(json['groupMembers']).map((item) => CurrentLocationModel?.fromJson(item)).toList(),
    );
  }

}