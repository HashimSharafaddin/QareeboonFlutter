import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hajj_tracking_app/config/app_dimensions.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/config/strings.dart';

import '../../config/gen/assets.gen.dart';

class OnBoardingWidgetTwo extends StatelessWidget {



  const OnBoardingWidgetTwo({ super.key});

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

        CustomPaint(
          size: Size(double.infinity, AppDimensions.getHeight(context, 37)),
          painter: CurvedBackgroundPainter(),
        ),





        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [



            Container(
              width: AppDimensions.getWidth(context, 70),
              // height: 180,

              child: Image.asset(
                ProjectAssets.icons.introImg2.path, // Your Image Here
                fit: BoxFit.cover,
              ),
            ),



            SizedBox(height:  AppDimensions.getHeight(context, 10)),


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
                            tr(Strings.onBoardingTitle2),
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
                      tr(Strings.onBoardingBody2),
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





      ],
    );
  }
}




class CurvedBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = Color(0xFFB9E9BE); // Green color

    Path path = Path();
    path.moveTo(0, 0); // Start from the top-left corner
    path.lineTo(0, size.height * 0.6); // Move down to start the curve

    path.quadraticBezierTo(
      size.width * 0.5, size.height * - 0.2, // Control point
      size.width, size.height * 0.6, // End point
    );

    path.lineTo(size.width, 0); // Top-right corner
    path.close(); // Close the shape

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}