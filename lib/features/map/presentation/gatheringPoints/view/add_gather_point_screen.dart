import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/features/map/presentation/gatheringPoints/widget/save_gather_point_dialog.dart';
import 'package:hajj_tracking_app/features/map/presentation/gatheringPoints/viewController/gather_point_controller.dart';
import '../../../../../utils/common_methods.dart';


class AddGatherPointScreen extends StatefulWidget {
  const AddGatherPointScreen({super.key});

  
  @override
  GatherPointState createState() => GatherPointState();
}

class GatherPointState extends State<AddGatherPointScreen> {


  GatheringPointsController ctrl = Get.find();


  Completer<GoogleMapController> _controller = Completer();
  static const LatLng _center = const LatLng(0.2564917, 42.151455);

  final Set<Marker> _markers = {};
  LatLng _lastMapPosition = _center;

  MapType _currentMapType = MapType.normal;
  String _title = "";
  String _detail = "";



  @override
  void initState() {
    super.initState();
    getUserCurrentLocation(context);

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [
            GoogleMap(
              mapToolbarEnabled: false,
              zoomControlsEnabled: false,
              myLocationButtonEnabled: false,
              rotateGesturesEnabled: false,
              tiltGesturesEnabled: false,
              compassEnabled: false,
              onMapCreated: _onMapCreated,
              initialCameraPosition: CameraPosition(target: _center, zoom: 1.0),
              markers: _markers,
              mapType: _currentMapType,
              onCameraMove: _onCameraMove,
              onTap: _handleTap,
            ),

            _mapTopButtons()

          ],
        ),


        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton:
        FloatingActionButton(
            heroTag: 'btnSave',
            child: const Icon(Icons.save,  color: Colors.black),
            backgroundColor: colorPrimary,
            foregroundColor: Colors.black,
            elevation: 0,
            shape: const CircleBorder(),
            onPressed: () { // save
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return SaveGatherPointDialog(latLng: _lastMapPosition,);
                },
              );
            }
            ),
        
      ),
    );
  }

  void _onMapCreated(GoogleMapController controller) {
    _controller.complete(controller);
  }

  void _onCameraMove(CameraPosition position) {
    _lastMapPosition = position.target;

    Timer(const Duration(milliseconds: 500), () {
      _onAddMarkerButtonPressed();
    });
  }



  getUserCurrentLocation(BuildContext context) async {

    var currentPosition = await getCurrentLocationPosition(context);
    if(currentPosition!=null){
      _lastMapPosition = LatLng(currentPosition.latitude, currentPosition.longitude);

      var currentCameraPos = CameraPosition(target: _lastMapPosition, zoom: 20,);
      GoogleMapController newController = await _controller.future;
      newController.animateCamera(CameraUpdate.newCameraPosition(currentCameraPos));

      _onAddMarkerButtonPressed();
    }
  }


  _onAddMarkerButtonPressed() {
    _markers.clear();
    setState(() {
      _markers.add(Marker(
          markerId: MarkerId(_lastMapPosition.toString()),
          position: _lastMapPosition,
          infoWindow: InfoWindow(title: _title, snippet: _detail),
          icon: BitmapDescriptor.defaultMarker));
    });
  }

  _handleTap(LatLng point) {
    _markers.clear();
    setState(() {
      _markers.add(Marker(
        markerId: MarkerId(point.toString()),
        position: point,
        infoWindow: InfoWindow(title: _title, snippet: _detail),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
      ));
    });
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
                  foregroundColor: Colors.black,
                  elevation: 0,
                  shape: const CircleBorder(),
                  onPressed: () {
                    getUserCurrentLocation(context);
                  }),
            ),
            const Spacer(),

          ],
        ),
      ),
    );
  }



}