import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hajj_tracking_app/config/strings.dart';
import '../../config/colors.dart';
import 'app_texts.dart';

const int enableGps = 1;
const int enableLocationPermission = 2;



class EnableLocationDialog extends StatelessWidget {

   final int type;
   const EnableLocationDialog({required this.type, Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {

    return
      Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child:
        Padding(padding: const EdgeInsets.all(15),
          child:
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [



             Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.gps_fixed_rounded, size: 25, color: colorPrimary,),
                  SizedBox(width: 5,),
                  Text(tr(Strings.location), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                ]
            ),


              const SizedBox(height: 30,),

              AppText(text: type == enableGps ? tr(Strings.must_enable_gps) : tr(Strings.must_enable_location_perm), size: 16,),

              const SizedBox(height: 30,),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  InkWell(
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: AppText(text: tr(Strings.cancel), size: 14, isBold: true,),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),

                  const SizedBox(width: 40,),

                  InkWell(
                    child:
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: AppText(text: tr(Strings.ok), size: 14, isBold: true,), ) ,
                    onTap: () async {

                      if(type==enableGps){
                        Navigator.of(context).pop();
                        Geolocator.openLocationSettings();
                      }

                      else if(type==enableLocationPermission){
                        Navigator.of(context).pop();
                        await Geolocator.openAppSettings();
                      }
                    },
                  ),

                ],
              )
              // Add more languages as needed
            ],
          ),

        )
    );
  }

}

