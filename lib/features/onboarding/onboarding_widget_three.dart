import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hajj_tracking_app/config/app_dimensions.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/config/strings.dart';

import '../../../../../config/gen/assets.gen.dart';

class OnBoardingWidgetThree extends StatelessWidget {



  const OnBoardingWidgetThree({ super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(

      children: [
        // Curved Background

        Container(
          height: AppDimensions.getHeight(context, 100),
          width: AppDimensions.getWidth(context, 100),
          color: Colors.white,
        ),


        Container(
          // width: AppDimensions.getWidth(context, 100),
          // height: 180,
          margin: EdgeInsets.only(top: AppDimensions.getHeight(context, 22)),

          child: Image.asset(
            ProjectAssets.icons.introImg33.path, // Your Image Here
            fit: BoxFit.fill,
          ),
        ),

        CustomPaint(
          size: Size(double.infinity, AppDimensions.getHeight(context, 37)),
          painter: CurvedBackgroundPainter(),
        ),


        Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          alignment: AlignmentDirectional.topEnd,
          child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Container(
                  margin: EdgeInsets.symmetric(vertical: 5),
                  child: Image.asset(
                    ProjectAssets.icons.logo.path,
                    fit: BoxFit.cover,
                    width: 120,
                    // height: 150,
                  )
              ),


              Container(
                margin: EdgeInsets.symmetric(vertical: 5),
                color: Colors.white,
                height: 0.8,
                width: 120,
              ),


              Image.asset(
                ProjectAssets.icons.logoLabel.path,
                fit: BoxFit.cover,
                width: 120,
                // height: 50,
              ),


            ],
          )
          ,

        ),





        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [


            const SizedBox(height: 25),

            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [



                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 20),
                    child:


                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [

                        Expanded(
                          child: Text(
                            tr(Strings.onBoardingTitle3),
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                          ),
                        ),

                        SizedBox(width: 30,)
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child:

                    Text(
                      tr(Strings.onBoardingBody3),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.black87, fontFamily: 'Cairo'),
                    ),

                  ),

                  SizedBox(height:  AppDimensions.getHeight(context, 12)),

                ],
              ),
            ),


            // Positioned(
            //     bottom: 50,
            //     left: 0,
            //     right: 0,
            //     child:
            //
            //
            //
            //
            //
            //
            // ),

          ],
        ),




        // Content in Column

      ],
    );
  }
}


class CurvedBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Color(0xFFB9E9BE); // Background color

    Path path = Path();
    path.moveTo(size.width, size.height * 0.55); // Start point (flipped)

    path.quadraticBezierTo(
      size.width * 0.15,  // Shift control point to the left
      size.height,        // Keep the vertical height
      0, size.height * 0.85, // End point on the left side
    );

    path.lineTo(0, 0);
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

// class CurvedBackgroundPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     Paint paint = Paint()
//       ..color = Color(0xFFB9E9BE); // Set the background color
//
//     Path path = Path();
//     path.moveTo(0, size.height * 0.55); // Start point
//
//     path.quadraticBezierTo(
//       size.width * 0.85,
//       size.height, // Right curve
//       size.width,
//       size.height * 0.85, // End point
//     );
//     path.lineTo(size.width, 0);
//     path.lineTo(0, 0);
//     path.close();
//
//     canvas.drawPath(path, paint);
//   }
//
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) {
//     return false;
//   }
// }
