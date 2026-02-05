import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../config/strings.dart';
import 'app_texts.dart';

class QrCodeDialog extends StatelessWidget {
  final String qrData;

   const QrCodeDialog({super.key, required this.qrData});


  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
      alignment: AlignmentDirectional.center,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      padding: const EdgeInsets.all(8),
                      child: AppText(size: 16, text: tr(Strings.groupQrCode), color: Colors.black87,)),


                  Expanded(child: Container()),
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.close_outlined, color: Colors.black,)),
                ],
              ),


              Container(
                margin: EdgeInsets.all(5),
                padding: EdgeInsets.all(5),

                child: Image.memory(base64Decode(qrData)),
              )

            ],
          ),
        ),
      );
  }

}
