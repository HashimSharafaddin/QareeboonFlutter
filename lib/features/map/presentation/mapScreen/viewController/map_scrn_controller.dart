import 'dart:async';
import 'dart:math';
import 'package:battery_plus/battery_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'package:geocoding/geocoding.dart';
 import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hajj_tracking_app/features/groups/domain/repo/groups_repository.dart';
import 'package:hajj_tracking_app/features/map/domain/request/add_gather_point_request.dart';
import 'package:hajj_tracking_app/features/map/domain/request/save_gps_request.dart';
import 'package:hajj_tracking_app/features/map/domain/models/current_location.dart';
import 'package:hajj_tracking_app/features/map/domain/models/current_location_circle.dart';
import 'package:hajj_tracking_app/features/map/domain/repo/map_repository.dart';
import 'package:hajj_tracking_app/features/map/domain/response/curr_locations_response.dart';
import 'package:hajj_tracking_app/features/map/presentation/mapScreen/widget/dialog_gathering_point_info.dart';
import 'package:hajj_tracking_app/utils/notification_service.dart';
import 'package:hajj_tracking_app/utils/shared_prefrences_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/data/data_source/network/api_callBack.dart';
import '../../../../../core/domain/utils/request_obj.dart';
import '../../../../../utils/common_methods.dart';
import '../../../../groups/domain/request/add_group_request.dart';
import '../../../../groups/domain/response/group_response.dart';
import '../../../domain/models/gathering_point.dart';
import '../helper/custom_pin.dart';

class MapScreenController extends GetxController {

  SharedPreferences preferences;
  MapRepository mapRepository;
  GroupsRepository groupRepository;

  MapScreenController({required this.mapRepository, required this.groupRepository, required this.preferences});


  @override
  void onReady() {
    super.onReady();
    getMyLocation(Get.overlayContext!);
    startGettingLocations();
  }



  var currentCameraPos =  CameraPosition(target: LatLng(20.2564917, 42.151455), zoom: 1,).obs;

  var refreshCameraPosition = false.obs;
  var isTrackingLocationsSuccess = false.obs;
  var deleteMembersMarkers = false.obs;

  var userInGroup = false.obs;
  var userIsGroupCreator = false.obs;

///////////////////////////////////////////////////////////////////


  Timer? _timer;

  void getCurrentLocationsStream() { // Fetch location data every 15 seconds
    const fetchInterval = Duration(milliseconds: 30000);
    _timer = Timer.periodic(fetchInterval, (Timer timer) {
      if (userInGroup.value && isTrackingLocationsSuccess.value) {
        getUserCurrentLocation(Get.overlayContext!, false);
      }
    });
  }

  void stopLocationsStream() {
    _timer?.cancel();
  }


  startGettingLocations(){
    getCurrentLocationsStream();
  }

///////////////////////////////////////////////////////////////////////////////

  var myLocation = LatLng(0, 0).obs;


  getMyLocation(BuildContext context){
    userInGroup.value = preferences.getBool(isUserInGroupPref) ?? false;
    userIsGroupCreator.value = preferences.getBool(isUserGroupCreatorPref) ?? false;
    getUserCurrentLocation(context, true);
  }


  getUserCurrentLocation(BuildContext context, bool refreshCameraPos) async {

    userInGroup.value = preferences.getBool(isUserInGroupPref) ?? false;


    var currentPosition = await getCurrentLocationPosition(context);
    if(currentPosition!=null){
      myLocation.value = LatLng(currentPosition.latitude, currentPosition.longitude);
      currentCameraPos.value = CameraPosition(target: myLocation.value,zoom: 18);
      if(refreshCameraPos) refreshCameraPosition.value = true;

      placemarkFromCoordinates(currentPosition.latitude, currentPosition.longitude).then((placeMarks) {
        if (placeMarks.isNotEmpty) {
          var output = '${placeMarks[0].country} , '
              '${placeMarks[0].locality} , '
              '${placeMarks[0].administrativeArea} , '
              '${placeMarks[0].subLocality} , '
              '${placeMarks[0].subAdministrativeArea} , '
              '${placeMarks[0].thoroughfare} , ';

          output = '$output - ${preferences.getString(manualAddressPref) ?? ''}';

          if(userInGroup.value || userIsGroupCreator.value) {
            sendCurrentLocation('${currentPosition.latitude},${currentPosition.longitude}', output);
          }
          else {
            _clearAllData();
          }

        }
      });
    }
  }



//////////////////////////////////////////////////////////////////////

  var pinPillPosition = 0.obs;
  var selectedMember = Rxn<CurrentLocationModel>();

  var membersList = RxList<CurrentLocationModel>();
  var currentGroup = Rxn<CurrentLocationCircleModel>();
  var gatheringPoint = Rxn<GatheringPointModel>();
  var unreadMessages = 0.obs;

  Future<void> sendCurrentLocation(String latLong, String description) async {
    var user = getUser();
    var grop = getGroup();
    var battery = Battery();
    var batLevel = await battery.batteryLevel;

    isTrackingLocationsSuccess.value = false;

    var request = SaveGpsPointRequest(
       gCode: grop.gCode,
        userId: user.uID.toString(),
        latLong: latLong,
        batteryLevel: '$batLevel',
        pointDesc: description
    );

    mapRepository.sendCurrentLocation(RequestObj(value: request), callBack: ApiCallBack<CurrentLocationsResponse>(
            onSuccess: (p0) {
              var group = p0.groupData!;
              var currList = p0.locationsList!;
              var point = p0.gatheringPoint;
              var newMsg = p0.newMessages;

              unreadMessages.value = int.tryParse(newMsg) ?? 0;
              currentGroup.value = group;
              membersList.value = currList;
              createCircle(group);

              if(point!=null){
                gatheringPoint.value = point;
                var latlng = LatLng(double.tryParse(point.latitude!)!, double.tryParse(point.longitude!)!);
                currentCameraPos.value =  CameraPosition(target: latlng, zoom: 18,);
                refreshCameraPosition.value = true;
                showGatheringPointNotification(point);
              }
              else {
                gatheringPoint.value = null;
                updateGatherPointExistence(isExist: false);
              }

              // checkOutCircleMembers(currList);
              isTrackingLocationsSuccess.value=true;
            },
            onError: (status) {
              if(status.ErrNo==5){ deleteExistGroup(); }
              _clearAllData();

            })
    );
  }


//////////////////////////////////////////////////////////////////////



  // markers and circle


  Future<Marker> createMyLocationMarker(LatLng item) async {
    BitmapDescriptor coloredIcon = await createMapPinMarker(myLocationMarker);  // Number each marker
    return Marker(
        markerId: const MarkerId('my_location'),
        position: item,
        icon:  coloredIcon,
        onTap: () {
          pinPillPosition.value = 0;
          selectedMember.value = null;

          var loc = LatLng(item.latitude, item.longitude);
          currentCameraPos.value = CameraPosition(target: loc,zoom: 18);
          refreshCameraPosition.value = true;
          },
      infoWindow:   InfoWindow(title: Strings.myLocation),
      anchor: const Offset(0.5, 0.5),
    );
  }

  Future<Marker> createMembersMarker(CurrentLocationModel item, int index) async {
    var markerType = item.isOnline?onlineLocationMarker:offlineLocationMarker;
    BitmapDescriptor coloredIcon = await createMapPinMarker(markerType);  // Number each marker
    return Marker(
      markerId: MarkerId(item.userName!),
      position: LatLng(double.parse(item.latitude!), double.parse(item.longitude!)),
      icon:  coloredIcon,
      infoWindow: InfoWindow(title: item.userName ?? ''),
      onTap: () {
         pinPillPosition.value = 1;
         selectedMember.value = item;
         var loc = LatLng(double.parse(item.latitude!), double.parse(item.longitude!));
         currentCameraPos.value = CameraPosition(target: loc,zoom: 18);
         refreshCameraPosition.value = true;
        },
      anchor: const Offset(0.5, 0.5),
      // ripple: false,
    );
  }


Future<Marker> createGatherPointMarker(GatheringPointModel item) async {
    BitmapDescriptor icon = await createGatherPointIcon();  // Number each marker
    return Marker(
      markerId: MarkerId('gathering_point_id'),
      position: LatLng(double.parse(item.latitude!), double.parse(item.longitude!)),
      icon:  icon,
      infoWindow: InfoWindow(title: item.pName ?? ''),
      onTap: () {// show gathering point info
        Get.dialog(GatheringPointDataDialog(model: item, isCreator: userIsGroupCreator.value,));
      },
      anchor: const Offset(0.5, 0.5),
    );
  }



  var circle = const Circle(circleId: CircleId('dottedCircle')).obs;
   final polyLinesList = <Polyline>[].obs;

  createCircle(CurrentLocationCircleModel model){
     polyLinesList.clear();
    circle.value =  Circle(
      circleId: const CircleId('dottedCircle'),
      center: LatLng(double.tryParse(model.latitude!)??0, double.tryParse(model.longitude!)??0),
      radius: double.tryParse(model.circleArea ?? '500')??100,
      strokeWidth: 0,
      fillColor: Colors.orangeAccent.withOpacity(.25),
    );


////////////////////////////////////

   var polyline = Polyline(
      polylineId: const PolylineId('dottedCircle'),
      color: Colors.black54,
      width: 2,
      patterns: [
        PatternItem.dash(20),
        PatternItem.gap(20),
      ],
      points: List<LatLng>.generate(360,
              (index) => calculateNewCoordinates(
                 double.tryParse(model.latitude!)?? 0 ,
                  double.tryParse(model.longitude!)?? 0,
                  double.tryParse(model.circleArea ?? '500')??100,
              double.parse(index.toString()))),
    );

    polyLinesList.add(polyline);
   }

  LatLng calculateNewCoordinates(double lat, double lon, double radiusInMeters, double angleInDegrees) {
    // Convert angle from degrees to radians
    double PI = 3.141592653589793238;
    double angleInRadians = angleInDegrees * PI / 180;
    // Constants for Earth's radius and degrees per meter
    const earthRadiusInMeters = 6371000; // Approximate Earth radius in meters
    const degreesPerMeterLatitude = 1 / earthRadiusInMeters * 180 / pi;
    final degreesPerMeterLongitude = 1 / (earthRadiusInMeters * cos(lat * PI / 180)) * 180 / pi;

    // Calculate the change in latitude and longitude in degrees
    double degreesOfLatitude = radiusInMeters * degreesPerMeterLatitude;
    double degreesOfLongitude = radiusInMeters * degreesPerMeterLongitude;

    // Calculate the new latitude and longitude
    double newLat = lat + degreesOfLatitude * sin(angleInRadians);
    double newLon = lon + degreesOfLongitude * cos(angleInRadians);
    return LatLng(newLat, newLon);
  }

//////////////////////////////////////////////////////////////////////////////


  // Notifications

  checkOutCircleMembers(List<CurrentLocationModel> list){
    for(CurrentLocationModel item in list){
      var msgTxt = '';
      if(item.isInsideCircleFlag=='0'){
        msgTxt = '$msgTxt ${item.userName} ,';
      }
      if(msgTxt.isNotEmpty){
        msgTxt = '${Strings.members} $msgTxt ${Strings.outCircle}';
        var msg = RemoteMessage(notification: RemoteNotification(title: Strings.outCircle ,body: msgTxt, ));
        showNotification(msg);
      }
    }
  }


  showGatheringPointNotification(GatheringPointModel model){
    var pointIsExist = preferences.getBool(gatherPointExistPref) ?? false;
    if(!pointIsExist && !userIsGroupCreator.value){
      var msgTxt = Strings.gatheringPointIsAdded;
      var msg = RemoteMessage(notification: RemoteNotification(title: Strings.gatheringPoint ,body: msgTxt, ));
      showNotification(msg);
    }

      updateGatherPointExistence(isExist: true);
  }



////////////////////////////////////////////////////////////////////////////////////

  Future<void> deleteGroup() async {
    var usr = getUser();
    var grop = getGroup();

    var request = AddGroupRequest(
        userId: usr.uID.toString(),
        gId: grop.gId,
        gCode: grop.gCode,
    );

    groupRepository.deleteGroup(RequestObj(value: request), callBack: ApiCallBack<String>(
        onSuccess: (p0) {
          deleteExistGroup();
          stopLocationsStream();

          userInGroup.value = false;
          userIsGroupCreator.value = false;
          _clearAllData();
        },
        onError: (msg) {

          CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
        }
    )
    );
  }



/////////////////////////////////////////////////////////////////////////////////////////////////


  // delete and exit from group

  var isDataLoading = false.obs;
  var isDataSuccess = false.obs;


  Future<void> updateStep(String stepNo) async {

    var usr = getUser();
    var grop = getGroup();

    isDataLoading.value =true;
    isDataSuccess.value =false;

    var request = AddGroupRequest(
        userId: usr.uID.toString(),
        gId: grop.gId,
        gCode: grop.gCode,
        currentStep: stepNo
    );

    groupRepository.editGroup(RequestObj(value: request), callBack: ApiCallBack<GroupDataResponse>(
        onSuccess: (p0) {
          saveGroup(p0.groupData!, true);
          isDataLoading.value = false;
          isDataSuccess.value =true;
          currentGroup.value!.currentStep=stepNo;

        },
        onError: (msg) {
          isDataLoading.value = false;
          isDataSuccess.value =false;
        }
    )
    );
  }


  Future<void> exitGroup() async {

    var usr = getUser();
    var grop = getGroup();

    var request = AddGroupRequest(
      userId: usr.uID.toString(),
      gId: grop.gId,
      gCode: grop.gCode,
    );

    groupRepository.exitGroup(RequestObj(value: request), callBack: ApiCallBack<String>(
        onSuccess: (p0) {
          deleteExistGroup();
          userInGroup.value = false;
          userIsGroupCreator.value = false;
          _clearAllData();
        },
        onError: (msg) {
          CommonMethods.showMySnackBar(Get.overlayContext!, Text(msg.ErrMsg));
        }
    )
    );
  }



///////////////////////////////////////////////////////////////////////////////

  Future<void>  updateGatherPoint(String pointID) async {

    var usr = getUser();
    var grop = getGroup();

    isDataLoading.value =true;
    isDataSuccess.value =false;

    var request = AddGatherPointRequest(
        userId: usr.uID.toString(),
        confirmFlag: '1',
        gCode: grop.gCode,
        gatheringPointId: pointID
    );

    mapRepository.updateGatherPoint(RequestObj(value: request), callBack: ApiCallBack<String>(
        onSuccess: (p0) {
          isDataLoading.value = false;
          isDataSuccess.value =true;
          _clearAllData();
          updateGatherPointExistence(isExist: false);

        },
        onError: (msg) {
          isDataLoading.value = false;
          isDataSuccess.value =false;
        }
    )
    );
  }


/////////////////////////////////////////////////////////////////////////////////////////////////



  _clearAllData(){

    // stopLocationsStream();

    deleteMembersMarkers.value=false;
    circle = const Circle(circleId: CircleId('dottedCircle')).obs;
    polyLinesList.clear();
    membersList.value = [];
    gatheringPoint.value=null;
    refreshCameraPosition.value=true;
    deleteMembersMarkers.value=true;
    isTrackingLocationsSuccess.value=true;

  }



}