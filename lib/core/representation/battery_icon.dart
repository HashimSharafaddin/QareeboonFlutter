import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BatteryIcon extends StatelessWidget {
  final int batteryLevel;
  final int batteryCharge;
  final double segmentHeight;
  final double segmentWidth;
  final Color segmentColor;

  const BatteryIcon({super.key,
        this.batteryLevel = 0,
        this.batteryCharge = 0,
        this.segmentHeight = 5,
        this.segmentWidth = 15,
        this.segmentColor = Colors.transparent});

  @override
  Widget build(BuildContext context) {
    return

      Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('$batteryCharge', style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
        SizedBox(height: 3,),
        Container(
          width: segmentWidth * 0.5,
          height: segmentHeight * 0.6,
          decoration: BoxDecoration(
              color: batteryLevel >= 5 ? segmentColor : Colors.transparent,
              border: const Border(
                top: BorderSide(width: 1.0, color: Colors.black54),
                right: BorderSide(width: 1.0, color: Colors.black54),
                left: BorderSide(width: 1.0, color: Colors.black54),
              )),
        ),
        Container(
          width: segmentWidth,
          height: segmentHeight,
          decoration: BoxDecoration(
              color: batteryLevel >= 4 ? segmentColor : Colors.transparent,
              borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(2), topLeft: Radius.circular(2)),
              border: Border.all(color: Colors.black54, width: 1)),
        ),
        Container(
          width: segmentWidth,
          height: segmentHeight,
          decoration: BoxDecoration(
              color: batteryLevel >= 3 ? segmentColor : Colors.transparent,
              border: const Border(
                  bottom: BorderSide(width: 1.0, color: Colors.black54),
                  right: BorderSide(width: 1.0, color: Colors.black54),
                  left: BorderSide(width: 1.0, color: Colors.black54))),
        ),
        Container(
          width: segmentWidth,
          height: segmentHeight,
          decoration: BoxDecoration(
              color: batteryLevel >= 2 ? segmentColor : Colors.transparent,
              border: const Border(
                  right: BorderSide(width: 1.0, color: Colors.black54),
                  left: BorderSide(width: 1.0, color: Colors.black54))),
        ),
        Container(
          width: segmentWidth,
          height: segmentHeight,
          decoration: BoxDecoration(
              color: batteryLevel >= 1 ? segmentColor : Colors.transparent,
              borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(2),
                  bottomLeft: Radius.circular(2)),
              border: Border.all(color: Colors.black54, width: 1)),
        ),
      ],
    );
  }
}



Widget getBatteryWidget(int batCharge){
  var level = 0;
  Color segmentClr = Colors.green;
  if(batCharge<=25){
    level=1;
    segmentClr = Colors.red;
  }
  else if(batCharge<=50){
    level=2;
    segmentClr = Colors.deepOrangeAccent;
  }
  else if(batCharge<=75){
    level=3;
    segmentClr = Colors.lightGreenAccent;
  }
  else if(batCharge>75){
    level=4;
    segmentClr = Colors.greenAccent;
  }

  return BatteryIcon(
    batteryLevel: level,
    segmentColor: segmentClr,
    batteryCharge: batCharge);
}
