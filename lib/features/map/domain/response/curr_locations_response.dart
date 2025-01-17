import '../models/current_location.dart';
import '../models/current_location_circle.dart';
import '../models/gathering_point.dart';

class CurrentLocationsResponse {

  CurrentLocationCircleModel? groupData;
  List<CurrentLocationModel>? locationsList;
  GatheringPointModel? gatheringPoint;
  String newMessages;

  CurrentLocationsResponse({required this.groupData, required this.locationsList, required this.gatheringPoint, required this.newMessages});

  factory CurrentLocationsResponse.fromJson(Map<String, dynamic> json) {
    return CurrentLocationsResponse(
      groupData: json['groupCircle'] == null ? null : CurrentLocationCircleModel?.fromJson(json['groupCircle']),
      locationsList: json['members']==null? null : List.from(json['members']).map((item) => CurrentLocationModel?.fromJson(item)).toList(),
      gatheringPoint: json['gatheringPoint'] == null ? null : GatheringPointModel?.fromJson(json['gatheringPoint']),
      newMessages: json['unreadMessages'] ?? '0',

    );
  }

}