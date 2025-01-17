import 'dart:ui';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;


const int myLocationMarker = 1;
const int onlineLocationMarker = 2;
const int offlineLocationMarker = 3;


Future<BitmapDescriptor> createMapPinMarker(int markerType) async {
  final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
  final Canvas canvas = Canvas(pictureRecorder);
  const double pinWidth = 150.0;
  const double pinHeight = 150.0;

  Color randomColor = markerType==1?Colors.deepPurple:(markerType==2?Colors.greenAccent:Colors.redAccent);

  Paint paint = Paint()..color = randomColor;

  // Start drawing the curved path for the bottom of the pin
  Path trianglePath = Path();
  trianglePath.moveTo(pinWidth / 2, pinHeight); // Start from the bottom middle of the pin

// Left curve (from bottom-middle to bottom-left)
  trianglePath.quadraticBezierTo(
    pinWidth / 2 - 7, pinHeight / 1.2, // Control point (affects the curve)
    pinWidth / 2 - 34.5, pinHeight / 1.5, // End point (bottom-left)
  );

// Right curve (from bottom-left to bottom-right)
  trianglePath.quadraticBezierTo(
    pinWidth / 2, pinHeight / 2, // Control point
    pinWidth / 2 + 34.5, pinHeight / 1.5, // End point (bottom-right)
  );

// Bottom curve (from bottom-right to bottom-middle)
  trianglePath.quadraticBezierTo(
    pinWidth / 2 + 7, pinHeight / 1.2, // Control point
    pinWidth / 2, pinHeight, // End point (back to bottom middle)
  );

  trianglePath.close(); // Close the path
  canvas.drawPath(trianglePath, paint);

//////////////////////////////////////////////////////////////////////////

  Paint ovalPaint = Paint()..color = randomColor;
  canvas.drawOval(Rect.fromCenter(center: Offset(pinWidth / 2, pinHeight / 2.2), width: 78, height: 110),  ovalPaint);

  // Draw the circle for the top part of the pin
  Paint circlePaint = Paint()..color = randomColor;
  canvas.drawCircle(Offset(pinWidth / 2, pinHeight / 2.40), 50.2, circlePaint);

  // Draw the circle as background for text
  Paint circlePaint1 = Paint()..color = Colors.white;
  canvas.drawCircle(Offset(pinWidth / 2, pinHeight / 2.5), 20, circlePaint1);


  // Convert canvas to image
  final ui.Image markerImage = await pictureRecorder.endRecording().toImage(
    pinWidth.toInt(),
    pinHeight.toInt(),
  );

  // Convert the image to byte data
  final ByteData? byteData = await markerImage.toByteData(format: ui.ImageByteFormat.png);
  final Uint8List markerBytes = byteData!.buffer.asUint8List();

  return BitmapDescriptor.fromBytes(markerBytes);
}




Future<BitmapDescriptor> createGatherPointIcon() async {
  final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
  final Canvas canvas = Canvas(pictureRecorder);
  const double pinWidth = 100.0;
  const double pinHeight = 100.0;
  Color circleColor = Colors.teal;

  Paint outerCirclePaint = Paint()..color = circleColor;
  canvas.drawCircle(Offset(pinWidth / 2, pinHeight / 2), 45, outerCirclePaint); // the outer circle

  Paint innerCirclePaint = Paint()..color = Colors.white;
  canvas.drawCircle(Offset(pinWidth / 2, pinHeight / 2), 25, innerCirclePaint);  // the inner circle

  // Draw the label inside the circle
  TextPainter textPainter = TextPainter(
    textDirection: TextDirection.ltr,
    textAlign: TextAlign.center,
  );


  final ui.Image markerImage = await pictureRecorder.endRecording().toImage(
    pinWidth.toInt(),
    pinHeight.toInt(),
  );

  final ByteData? byteData = await markerImage.toByteData(format: ui.ImageByteFormat.png);
  final Uint8List markerBytes = byteData!.buffer.asUint8List();

  return BitmapDescriptor.fromBytes(markerBytes);
}
