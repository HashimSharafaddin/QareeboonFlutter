import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/features/map/presentation/mapScreen/viewController/map_scrn_controller.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../../../../../core/representation/main_button.dart';
import '../../../../../utils/common_methods.dart';

class ManageStepsDialog extends  StatefulWidget {

  final String groupType;
  final String currentStep;

  const ManageStepsDialog({super.key, required this.groupType, required this.currentStep});

  @override
  ManageStepsDialogState createState() => ManageStepsDialogState();
}

class ManageStepsDialogState extends State<ManageStepsDialog> {

  MapScreenController ctrl = Get.find();


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ctrl.isDataSuccess.listen((p0) {
        if (p0 && mounted && Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      });
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    // ctrl.dispose();
    // Get.delete()
  }


  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
      alignment: AlignmentDirectional.center,
      shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.white), borderRadius: BorderRadius.circular(16)),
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
                  AppText(size: 16, text: tr(Strings.manageSteps), color: colorPrimary, isBold: true,),
                  Expanded(child: Container()),
                  IconButton(icon: Icon(CupertinoIcons.clear_circled, size: 25, color: Colors.black),
                      onPressed: () {Navigator.pop(context); // Close the bottom sheet
                      })
                ],
              ),
            ),

        
        
            SizedBox(height: 15,),
        
        
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppText(text: '${tr(Strings.currentStep)} : ' , size: 14, color: Colors.grey),
                SizedBox(width: 4,),
                AppText(
                    text: getCurrentGroupStepName(int.parse(widget.currentStep), widget.groupType),
                    size: 14, color: Colors.black),
              ],
            ),
        
        
            SizedBox(height: 15,),
        
        
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppText(text: '${tr(Strings.nextStep)} : ' , size: 14, color: Colors.grey),
                SizedBox(width: 4,),
                AppText(
                    text: getCurrentGroupStepName(int.tryParse(widget.currentStep)!+1, widget.groupType),
                    size: 14, color: Colors.black),
              ],
            ),
        
        
        
            SizedBox(height: 15,),
        
        

            Obx(() =>
        
            Padding(padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
              child:
              ctrl.isDataLoading.value?
              CircularProgressIndicator():
              MainButton(
                  text: tr(Strings.goToNextRitual),
                  onTap: () {
                    ctrl.updateStep('${int.tryParse(widget.currentStep)!+1}');
                  }
              )
            )
            )
        
        
          ],
        ),
      ),
    );
  }



}
