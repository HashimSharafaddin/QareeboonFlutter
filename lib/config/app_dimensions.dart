
import 'package:flutter/material.dart';


class AppDimensions {

  static double getReportScreensHeight(BuildContext context){
    return MediaQuery.of(context).size.height;
  }



  static double getHeight(BuildContext context, double value){
    double ratio = value/100;
    return    MediaQuery.of(context).size.height*ratio;
  }


  static double getWidth(BuildContext context, double value){
    double ratio = value/100;
    return    MediaQuery.of(context).size.width*ratio;
  }

}
