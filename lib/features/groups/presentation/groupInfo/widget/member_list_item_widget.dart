import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/battery_icon.dart';
import '../../../../map/domain/models/current_location.dart';

class MemberItemListWidget extends StatelessWidget {

 final CurrentLocationModel model;

  const MemberItemListWidget({
    required this.model,
    super.key});

  @override
  Widget build(BuildContext context) {
    return

      Container(
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.symmetric(vertical: 5,horizontal: 1),
          decoration: const BoxDecoration(
            color: Colors.white60,
            borderRadius: BorderRadius.all(Radius.circular(15)),

          ),
          child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:   model.isOnline? Colors.green.shade200: Colors.red.shade300,
                    ),
                    child:  Icon(Icons.person, color: Colors.white)
                ),

                Expanded(
                  child: Container(
                    margin: EdgeInsetsDirectional.only(end: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[


                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(model.userName!, style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),

                            SizedBox(width: 4,),

                            model.creatorFlag=='1'?
                            Container(
                              padding: EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: Colors.yellow.shade700,
                                shape: BoxShape.circle
                              ),
                              child: Icon(Icons.star, color: Colors.white, size: 15, ),
                            ):Container(),



                            Spacer(),
                            getBatteryWidget(int.tryParse(model.batteryLevel!)?? 50 ),
                            SizedBox(width: 4,),
                          ],
                        ),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(tr(Strings.mobile), style: TextStyle(fontSize: 12, color: Colors.grey)),
                            SizedBox(width: 4,),
                            Text(model.mobile!, style: TextStyle(fontSize: 12, color: Colors.black)),
                          ],
                        ),

                        SizedBox(height: 4,),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(tr(Strings.age), style: TextStyle(fontSize: 12, color: Colors.grey)),
                            SizedBox(width: 4,),
                            Text(model.age!, style: TextStyle(fontSize: 12, color: Colors.black)),
                          ],
                        ),

                        SizedBox(height: 4,),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(tr(Strings.lastActive), style: TextStyle(fontSize: 12, color: Colors.grey)),
                            SizedBox(width: 4,),

                            Text(model.gpsDate!, style: TextStyle(fontSize: 12, color: model.isOnline? Colors.green: Colors.red)),

                            SizedBox(width: 4,),
                            Flexible(child: AppText(text:'(${model.pointDesc!})',size: 10))

                          ],
                        ),

                      ], // end of Column Widgets
                    ), // end of Column
                  ), // end of Container
                ),

              ])
      );
  }
}

