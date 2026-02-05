import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/core/representation/custom_input_widget.dart';
import 'package:hajj_tracking_app/features/map/presentation/mapScreen/viewController/map_scrn_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/main_button.dart';
import '../../../../../utils/common_methods.dart';
import '../../../../../utils/shared_prefrences_helper.dart';

class ManualLocationDescDialog extends  StatelessWidget{

  final MapScreenController ctrl = Get.find();
  final SharedPreferences prefs = Get.find();

  TextEditingController textEditingController = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    textEditingController.text = prefs.getString(manualAddressPref) ?? '';
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
      alignment: AlignmentDirectional.center,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.white),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  AppText(size: 16, text: tr(Strings.specifyLayer), color: colorPrimary, isBold: true,),
                  Expanded(child: Container()),
                  IconButton(
                      icon: Icon(CupertinoIcons.clear_circled, size: 25, color: Colors.black),
                      onPressed: () {
                        Navigator.pop(context); // Close the bottom sheet
                      },
                  )
                ],
              ),
            ),

        ///////////////////////////////////////////////////////////////

            SizedBox(height: 15,),

            CustomInputWidget(
                kController: textEditingController,
                topLabel: tr(Strings.myLocation),
                onSaved: (newValue) {}
            ),

            SizedBox(height: 15,),


            MainButton(
                  text: tr(Strings.save),
                  onTap: () {
                    prefs.setString(manualAddressPref,textEditingController.text) ;
                    Navigator.pop(context);
                  }
              )

          ],
        ),
      ),
      // ),
    );
  }



}
