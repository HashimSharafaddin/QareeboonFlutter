import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/hajj_steps_model.dart';

import '../../config/strings.dart';
import '../../utils/common_methods.dart';
import 'app_texts.dart';

class ConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onConfirm;


  ConfirmationDialog({super.key, required this.title, required this.message, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return

      Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
          child:
          Padding(padding: EdgeInsets.all(15),
            child:
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(  title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),), // Localized title

                const SizedBox(height: 30,),

                AppText(text: message, size:  16,),

                const SizedBox(height: 30,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    InkWell(
                      child: Padding(padding: EdgeInsets.all(10),
                        child:
                        AppText(text: Strings.cancel , size:  14, isBold: true,), // Localized title
                      ) ,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),

                    const SizedBox(width: 40,),

                    InkWell(
                      onTap: () {
                        onConfirm();
                        Navigator.of(context).pop();
                      },
                      child:
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: AppText(text: Strings.ok, size:  14, isBold: true,), ) ,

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
