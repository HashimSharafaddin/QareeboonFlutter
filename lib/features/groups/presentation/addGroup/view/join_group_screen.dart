import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/features/groups/presentation/addGroup/widget/mobile_scanner_overlay.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../viewController/add_group_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class JoinGroupScreen extends StatefulWidget {
  const JoinGroupScreen({super.key});

  @override
  JoinGroupScreenState createState() => JoinGroupScreenState();

}


class JoinGroupScreenState extends State<JoinGroupScreen> with WidgetsBindingObserver {

  AddGroupController ctrl = Get.find();

  final MobileScannerController controller = MobileScannerController();
  StreamSubscription<Object?>? _subscription;


  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // If the controller is not ready, do not try to start or stop it.
    // if (!controller.value.hasCameraPermission) {
    //   return;
    // }

    switch (state) {
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        return;
      case AppLifecycleState.resumed: // Restart the scanner when the app is resumed.
      // Don't forget to resume listening to the barcode events.
        _subscription = controller.barcodes.listen(_handleBarcode);

        unawaited(controller.start());
      case AppLifecycleState.inactive: // Stop the scanner when the app is paused.  Also stop the barcode events subscription.
        unawaited(_subscription?.cancel());
        _subscription = null;
        unawaited(controller.stop());
    }
  }




  @override
  void initState() {
     super.initState();
     WidgetsBinding.instance.addObserver(this);  // Start listening to lifecycle changes.
     _subscription = controller.barcodes.listen(_handleBarcode); // Start listening to the barcode events.
     unawaited(controller.start());// Finally, start the scanner itself.


  }

  @override
  Future<void> dispose() async {
    super.dispose();
    WidgetsBinding.instance.removeObserver(this);
    // Stop listening to the barcode events.
    unawaited(_subscription?.cancel());
    _subscription = null;
    // Dispose the widget itself.
    super.dispose();
    // Finally, dispose of the controller.
    await controller.dispose();
  }

  void _handleBarcode(BarcodeCapture capture) {
    if (mounted) {
      final List<Barcode> barcodes = capture.barcodes;
      if(!ctrl.isQrScanned){
        ctrl.onQrScanned(barcodes[0].rawValue.toString());
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: AppText(text: Strings.joinGroup, size: 24, color: Colors.white),
          leading: IconButton(
            color: Colors.white,
            icon: const Icon(Icons.arrow_back_ios_rounded),
            onPressed: () {
              Get.back();
            },
          ),
          flexibleSpace: Container(decoration:  BoxDecoration(color: Colors.black)),
          elevation: 0,
        ),


          body: SafeArea(
            child:
            Stack(
              children: [
                screenBody(context),
              ],
            )
          ),
      );
  }


  screenBody(BuildContext context){

    return
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // const Padding(padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            //   child: AppText(text: 'scan the code', size: 14, color: Colors.black)),

          Expanded(
            child:

            BarcodeScannerWithOverlay(onDetect: _handleBarcode)

            // MobileScanner(
            //     onDetect: _handleBarcode
            //     ),
          )

        ],
        );
  }

}

