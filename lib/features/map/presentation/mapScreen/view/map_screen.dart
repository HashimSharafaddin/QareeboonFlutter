import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hajj_tracking_app/config/app_routes.dart';
import 'package:hajj_tracking_app/core/representation/confirmation_dialog.dart';
import 'package:hajj_tracking_app/features/map/domain/models/current_location.dart';
import 'package:hajj_tracking_app/features/map/presentation/mapScreen/viewController/map_scrn_controller.dart';
import 'package:hajj_tracking_app/features/map/presentation/mapScreen/widget/dialog_manage_steps.dart';
import 'package:hajj_tracking_app/features/map/presentation/mapScreen/widget/fab_item.dart';
import 'package:hajj_tracking_app/features/map/presentation/mapScreen/widget/member_info_widget.dart';
import 'package:hajj_tracking_app/utils/common_methods.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../config/colors.dart';
import '../../../../../config/gen/assets.gen.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/hajj_steps_dialog.dart';
import '../../../../../core/representation/main_button.dart';
import '../../../../../utils/shared_prefrences_helper.dart';
import '../../../domain/models/gathering_point.dart';
 import '../widget/dialog_manual_loc_desc.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  MapScreenState createState() => MapScreenState();
}

class MapScreenState extends State<MapScreen> {
  MapScreenController ctrl = Get.find();

  final Completer<GoogleMapController> _mapController = Completer();
  final _expandableFabKey = GlobalKey<ExpandableFabState>();

  final List<Marker> _markers = <Marker>[];

  final _mapMarkerSC = StreamController<List<Marker>>();
  StreamSink<List<Marker>> get _mapMarkerSink => _mapMarkerSC.sink;
  Stream<List<Marker>> get mapMarkerStream => _mapMarkerSC.stream;

  void _onMapCreated(GoogleMapController controller) {
    _mapController.complete(controller);
  }

  Future<void> _disposeController() async {
    final GoogleMapController controller = await _mapController.future;
    controller.dispose();
  }

  @override
  void initState() {
    super.initState();


    ctrl.deleteMembersMarkers.listen((p0) async {
      if (p0) {
          _markers.removeWhere((item) { return item.markerId.value != 'my_location'; });
          _mapMarkerSink.add(_markers);
       }
    });

    ctrl.refreshCameraPosition.listen((p0) async {
      if (p0) {
        GoogleMapController newController = await _mapController.future;
        newController.animateCamera(CameraUpdate.newCameraPosition(ctrl.currentCameraPos.value));
        ctrl.refreshCameraPosition.value = false;
       }
    });

    ctrl.isTrackingLocationsSuccess.listen((p0) async { // generate Markers
      Future.delayed(const Duration(milliseconds: 10)).then((value) {
        _markers.removeWhere((item) {
          return item.markerId.value != 'my_location';
        });
        _mapMarkerSink.add(_markers);

        for (var element in ctrl.membersList) {
          createOtherUsersMarkers(element, _mapMarkerSink, ctrl.membersList.indexOf(element));
        }

        if(ctrl.gatheringPoint.value!=null){
          createGatherPointMarker(ctrl.gatheringPoint.value!, _mapMarkerSink);
        }
       });
    });

    ctrl.myLocation.listen((p0) {
      createMyLocMarkers(p0, _mapMarkerSink);
    });
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Obx(() =>
          Scaffold(
              body: SafeArea(
                top: false,
                child: Stack(
                  children: [
                    StreamBuilder<List<Marker>>(
                        stream: mapMarkerStream,
                        builder: (context, snapshot) {
                          return
                            GoogleMap(
                              initialCameraPosition: ctrl.currentCameraPos.value,
                              mapToolbarEnabled: false,
                              myLocationEnabled: false,
                                myLocationButtonEnabled: false,
                                rotateGesturesEnabled: false,
                                tiltGesturesEnabled: false,
                                circles: {ctrl.circle.value},
                                polylines: Set<Polyline>.of(ctrl.polyLinesList.toList()),
                                zoomControlsEnabled: false,
                                onMapCreated: _onMapCreated,
                                onCameraMove: (position) {
                                  ctrl.currentCameraPos.value = position;
                                },
                                markers: Set<Marker>.of(snapshot.data ?? []),
                                onTap: (argument) {
                                  ctrl.pinPillPosition.value = 0;
                                  ctrl.selectedMember.value = null;
                                  },
                              );
                        }),

                    _mapTopButtons(),
                    ctrl.selectedMember.value != null ?
                    MemberInfoWidget(model: ctrl.selectedMember.value!, pinPillPosition: ctrl.pinPillPosition.value.toDouble()) :
                    Container()
                  ],
                ),
              ),
              floatingActionButtonLocation: ExpandableFab.location,
              floatingActionButton:
              ExpandableFab(
                  type: ExpandableFabType.fan,
                  duration: const Duration(milliseconds: 300),
                  pos: ExpandableFabPos.center,
                  distance: 120,
                  fanAngle: 150,
                  key: _expandableFabKey,
                  overlayStyle: ExpandableFabOverlayStyle(
                  blur: 5, color: Colors.grey.withOpacity(0.5)),
                  openButtonBuilder: RotateFloatingActionButtonBuilder(
                      heroTag: 'btnShowOptions',
                      child: Image.asset(ProjectAssets.icons.kaabahIcon.path, height: 40, width: 40,),
                      fabSize: ExpandableFabSize.regular,
                  foregroundColor: Colors.white,
                  backgroundColor: colorPrimary,
                  shape: const CircleBorder()),
              closeButtonBuilder: DefaultFloatingActionButtonBuilder(
                  heroTag: 'btnCloseOptions',
                  child: const Icon(Icons.close),
                  fabSize: ExpandableFabSize.small,
                  foregroundColor: Colors.white,
                  backgroundColor: colorPrimary,
                  shape: const CircleBorder()),
              children: getExpandFabChildren()))),
    );
  }

  List<Widget> getExpandFabChildren() {
    return ctrl.userInGroup.value ?
    getUserInGroupFabs(): getUserWithoutGroupFabs();
  }

  _mapTopButtons() {
    return SafeArea(
      child:
      Padding(
        padding: EdgeInsets.all(15),
        child: Row(
          children: [
            Container(
              alignment: AlignmentDirectional.topStart,
              child: FloatingActionButton.small(
                  heroTag: 'btnGps',
                  child: const Icon(Icons.gps_fixed, size: 25, color: Colors.black),
                  backgroundColor: colorPrimary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: const CircleBorder(),
                  onPressed: () {
                    ctrl.getMyLocation(context);
                  }),
            ),
            const Spacer(),


            Obx(() =>

            ctrl.userInGroup.value ?
            Container(
                alignment: AlignmentDirectional.topEnd,
                child:
                Stack(
                  children: [
                    FloatingActionButton.small(
                      heroTag: 'btnMessages',
                      elevation: 0,
                      shape: const CircleBorder(),
                      backgroundColor: colorPrimary,
                      foregroundColor: Colors.white,
                      child: const Icon(CupertinoIcons.mail, size: 25, color: Colors.black ),
                      onPressed: () {
                        Get.toNamed(messagingScreen);
                      },
                    ),

                    Visibility(
                        visible: ctrl.unreadMessages.value>0,
                        child: Container(
                          margin: EdgeInsets.all(10),
                          decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                          height: 10,
                          width: 10,
                        ))
                  ],
                )
            ) : Container()),

            SizedBox(width: 10),

            Container(
              alignment: AlignmentDirectional.topEnd,
              child: FloatingActionButton.small(
                heroTag: 'btnProfile',
                elevation: 0,
                shape: const CircleBorder(),
                backgroundColor: colorPrimary,
                foregroundColor: Colors.white,
                child: const Icon(Icons.person, size: 25, color: Colors.black ),
                onPressed: () {Get.toNamed(routeProfileScreen);},
              ),
            ),

          ],
        ),
      ),
    );
  }

  createMyLocMarkers(LatLng item, StreamSink<List<Marker>> mapMarkerSink) async {
    var marker = await ctrl.createMyLocationMarker(item);
    _markers.removeWhere((item) =>  item.markerId.value == 'my_location');
    _markers.add(marker);
    mapMarkerSink.add(_markers);
  }

  createOtherUsersMarkers(CurrentLocationModel item, StreamSink<List<Marker>> mapMarkerSink, int index) async {
    var marker = await ctrl.createMembersMarker(item, index);
    _markers.add(marker);
    mapMarkerSink.add(_markers);
  }

  createGatherPointMarker(GatheringPointModel item, StreamSink<List<Marker>> mapMarkerSink) async {
    var marker = await ctrl.createGatherPointMarker(item);
    _markers.add(marker);
    mapMarkerSink.add(_markers);
  }


/////////////////////////////////////////////////////////////////////////////////////////////////


  getUserInGroupFabs(){

    return [

      ctrl.userIsGroupCreator.value ?
      MyExpandableFabItem(
          title: tr(Strings.deleteGroup),
          icon: const Icon(Icons.delete_forever_sharp, size: 25, color: colorPrimary),
          onClick: () {
            final state = _expandableFabKey.currentState;
            if (state != null) {state.toggle();}


            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return
                  ConfirmationDialog(
                      title: tr(Strings.deleteGroup),
                      message: tr(Strings.confirmation),
                      onConfirm: () {
                        ctrl.deleteGroup();
                      });
              },
            );

          }) :
          // not creator
      MyExpandableFabItem(
          title: tr(Strings.exitGroup),
          icon: const Icon(Icons.exit_to_app, size: 25, color:colorPrimary),
          onClick: () {
            final state = _expandableFabKey.currentState;
            if (state != null) state.toggle();

            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return
                  ConfirmationDialog(
                      title: tr(Strings.exitGroup),
                      message: tr(Strings.confirmation),
                      onConfirm: () {
                        ctrl.exitGroup();
                      });
              },
            );
          }
          ),

////////////////////////////////////////////////////////////////////


      MyExpandableFabItem(
          title: tr(Strings.groupInfo),
          icon: const Icon(Icons.info_outlined, size: 25, color: colorPrimary),
          onClick: () {
            final state = _expandableFabKey.currentState;
            if (state != null) state.toggle();
            Get.toNamed(routeGroupInfoScreen);
          }),

//////////////////////////////////////////////////////////////////////////

      ctrl.userIsGroupCreator.value ?
      MyExpandableFabItem(
          title: tr(Strings.manageSteps),
          icon: Image.asset(ProjectAssets.icons.icHajjPerson.path, fit: BoxFit.cover, width: 25, height: 25,),
          onClick: () {
            final state = _expandableFabKey.currentState;
            if (state != null) state.toggle();
            if(ctrl.currentGroup.value!=null){
              // open manage steps dialog
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return ManageStepsDialog(
                      groupType: ctrl.currentGroup.value!.groupType ?? '1' ,
                      currentStep: ctrl.currentGroup.value!.currentStep! ??'');
                },
              );


            }
          }) :

      MyExpandableFabItem(
          title: tr(Strings.currentStep),
          icon: const Icon(CupertinoIcons.arrow_swap, size: 25, color: colorPrimary),
          onClick: () {
            final state = _expandableFabKey.currentState;
            if (state != null) state.toggle();
            if(ctrl.currentGroup.value!=null){
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return  HajjStepsDialog(
                      groupType: ctrl.currentGroup.value!.groupType!,
                      currentStep: ctrl.currentGroup.value!.currentStep! );
                },
              );
            }
          }),

//////////////////////////////////////////////////////////////////////////

      ctrl.userIsGroupCreator.value ?
      MyExpandableFabItem(
          title: tr(Strings.gatheringPoint),
          icon: const Icon(Icons.group_add_outlined, size: 25, color: colorPrimary),
          onClick: () {
            final state = _expandableFabKey.currentState;
            if (state != null) { state.toggle(); }
            checkAddGatherPointAbility();
          }) :

      MyExpandableFabItem(
          title: tr(Strings.specifyLayer),
          icon: const Icon(Icons.layers, size: 25, color: colorPrimary),
          onClick: () {
            final state = _expandableFabKey.currentState;
            if (state != null) {state.toggle();}
            showDialog( // specify layer
              context: context,
              builder: (BuildContext context) {
                return ManualLocationDescDialog();
              },
            );

          }),

      ];
  }

  getUserWithoutGroupFabs(){
    return [
        MyExpandableFabItem(
            title: tr(Strings.addGroup),
            icon: const Icon(Icons.create, size: 25, color: colorPrimary),
            onClick: () async {
              final state = _expandableFabKey.currentState;
              if (state != null) state.toggle();
              var result = await Get.toNamed(routeAddGroupScreen);
              if (result) {
                ctrl.getMyLocation(context);
              }

            }),
        MyExpandableFabItem(
            title: tr(Strings.joinGroup),
            icon: const Icon(Icons.group_add_outlined, size: 25, color: colorPrimary),
            onClick: () async {
              final state = _expandableFabKey.currentState;
              if (state != null) state.toggle();
              var result = await Get.toNamed(routeJoinGroupScreen);
              if (result) {
                ctrl.getMyLocation(context);
              }

            }),
      ];

  }



  checkAddGatherPointAbility() async {
    SharedPreferences prefs = ctrl.preferences;
    var pointIsExist = prefs.getBool(gatherPointExistPref) ?? false;
    if(pointIsExist){
      CommonMethods.showMySnackBar(context, Text(tr(Strings.gatheringPointAlreadyExists)));
    }
    else {

      var result = await Get.toNamed(addGatherPointScreen);
      if (result) {
        ctrl.getMyLocation(context);
      }
    }
  }

////////////////////////////////////////////////////////////////////////////////////




  Future<bool> _onWillPop() {
    showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return
          Dialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child:
              Padding(padding: EdgeInsets.all(15),
                child:
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(tr(Strings.exit), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),

                    const SizedBox(height: 30,),

                    AppText(text: tr(Strings.confirmation), size: 16,),

                    const SizedBox(height: 30,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        Flexible(
                          child: MainButton(
                            text: tr(Strings.cancel),
                            color: backgroundGray,
                            textColor: colorPrimary,
                            onTap: () {
                              Navigator.of(context).pop<bool>(false);
                            },
                          ),
                        ),


                        const SizedBox(width: 15,),

                        Flexible(
                          child: MainButton(
                            text: tr(Strings.ok),
                            onTap: () {Navigator.of(context).pop<bool>(true);}),
                        )
                      ],
                    ),

                    SizedBox(height: 5,)
                  ],
                ),

              )
          );
      },
    ).then((value) {
      if(value==true) SystemNavigator.pop();

    });

    return Future.value(false);



  }




}
