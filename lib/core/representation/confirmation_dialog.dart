import 'package:easy_localization/easy_localization.dart';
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


  const ConfirmationDialog({super.key, required this.title, required this.message, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return

      Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child:
          Padding(padding: EdgeInsets.all(15),
            child:
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(  title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),), // Localized title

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
                        AppText(text: tr(Strings.cancel), size: 14, isBold: true,),
                      ) ,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),

                    const SizedBox(width: 40,),

                    InkWell(
                      onTap: () {
                        Navigator.of(context).pop();
                        onConfirm();
                      },
                      child:
                      Padding(padding: EdgeInsets.all(10), child: AppText(text: tr(Strings.ok), size: 14, isBold: true,)),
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
